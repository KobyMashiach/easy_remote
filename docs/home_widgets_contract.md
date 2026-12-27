# Home Widgets — Flutter ⇄ Native contract

The Flutter app (Dart) and the native widgets (Android Glance, iOS WidgetKit)
share data only through the `home_widget` key/value store:

- Android: `SharedPreferences` named `HomeWidgetPreferences` (what `home_widget` writes to).
- iOS: `UserDefaults(suiteName: "group.com.KHEasyDev.easy_remote")` (App Group).

All values are **strings** (JSON-encoded where noted).

## Keys

| Key | Type | Content |
|---|---|---|
| `er_backend` | string | `ha` (Home Assistant, default when absent) or `tuya` (Smart Life through Tuya's cloud, no server). Selects which API the native actions call. |
| `er_tuya` | JSON `{base_url, access_id, access_secret}` or absent | Tuya cloud project keys, when `er_backend` is `tuya`. `base_url` like `https://openapi.tuyaeu.com`, no trailing slash. |
| `er_tuya_token` | JSON `{access_token, expires_at_ms}` or absent | Written **by the native side**: cached Tuya token. The app clears it when the keys change. |
| `er_base_urls` | JSON `string[]` | Home Assistant base URLs in priority order, e.g. `["http://192.168.1.10:8123","https://home.tailnet.ts.net"]`. No trailing slash. Try each in order (connect timeout 4s) until one answers. |
| `er_token` | string | Long-Lived Access Token. Sent as `Authorization: Bearer <token>`. |
| `er_list_devices` | JSON `WidgetDevice[]` (≤ 8) | Devices for the **List** widget. |
| `er_grid_devices` | JSON `WidgetDevice[]` (≤ 6) | Devices for the **2-column Grid** widget. |
| `er_boiler` | JSON `WidgetBoiler` or absent | Device for the **Single-Device (Boiler)** widget. |
| `er_tami4` | JSON `{refresh_token}` or absent | Tami4 Edge account for the **Tami4 boil** button. Written by the app when the user pastes a token, and **rewritten by the native side** whenever Strauss rotates it. |
| `er_tami4_session` | JSON `{access_token, expires_at_ms, device_id}` or absent | Written **by the native side**: cached access token and the bar's id. The app clears it when the token changes. |
| `er_tv` | JSON `{mac}` or absent | TV for the **TV on** button; `mac` as `AA:BB:CC:DD:EE:FF`. |
| `er_tami4_status`, `er_tv_status` | JSON `{status, at}` or absent | Written **by the native side**: `WORKING`, `DONE` or `FAILED` with epoch ms, shown for a moment after a tap. Older than 20 s (or absent) = idle. |

### `WidgetDevice`
```json
{ "entity_id": "light.living_room", "name": "אור סלון", "icon": "light", "state": "on" }
```
- Optional `tuya` (only when `er_backend` = `tuya`):
  `{ "device_id": "bf75…", "power_code": "switch_1", "countdown_code": "countdown_1", "ir_hub_id": "bf1d…" }`
  — every field but `device_id` may be absent. `ir_hub_id` present ⇒ an air conditioner learned on an IR hub.
- `icon` ∈ `light | switch | climate | cover | boiler | fan | plug | generic`
- `state` is the raw HA state string (`on`, `off`, `heat`, `cool`, `open`, `closed`, `unavailable`, …).
  A device is **active** when state is not one of `off`, `closed`, `unavailable`, `unknown`, `idle`.

### `WidgetBoiler`
```json
{ "entity_id": "switch.boiler", "name": "בוילר", "state": "on",
  "ends_at": 1765210000000, "duration_ms": 3600000 }
```
- `ends_at`: epoch milliseconds when the server-side auto-off fires, or `null`.
- `duration_ms`: total length of the running timer (for the ring's fraction), or `null`.
- Remaining = `ends_at - now`; when ≤ 0 or null, show `00:00:00` and an empty ring.

## Native actions (background REST, app not opened)

### Toggle (List + Grid)
1. `POST {base}/api/services/homeassistant/toggle` body `{"entity_id":"<id>"}`
2. `GET {base}/api/states/<id>` → write the returned `state` back into the device in its list key.
3. Re-render the widget.

### Boiler preset (30 / 60 / 90 / 120 minutes)
1. `POST {base}/api/services/homeassistant/turn_on` body `{"entity_id":"<id>"}`
2. `POST {base}/api/config/automation/config/<autoOffId>` with the **auto-off automation** below.
3. Write `state:"on"`, `ends_at: now + N·60000`, `duration_ms: N·60000` into `er_boiler`; re-render.

### Boiler off (status button)
1. `POST {base}/api/services/homeassistant/turn_off` body `{"entity_id":"<id>"}`
2. `DELETE {base}/api/config/automation/config/<autoOffId>` (404 is fine)
3. Write `state:"off"`, `ends_at:null`, `duration_ms:null`; re-render.

### Auto-off automation (must be byte-for-byte the same shape as the Dart `AutoOffAutomation`)
`autoOffId` = `easyremote_autooff_` + entity_id with `.` replaced by `_`.
`end` = now + N minutes, in the **device's local time zone** (HA runs in the same home).

```json
{
  "id": "easyremote_autooff_switch_boiler",
  "alias": "easyRemote · auto-off · switch.boiler",
  "description": "Created by easyRemote",
  "mode": "single",
  "triggers": [{ "trigger": "time", "at": "HH:mm:ss" }],
  "conditions": [{ "condition": "template",
    "value_template": "{{ now().strftime('%Y-%m-%d') == 'yyyy-MM-dd' }}" }],
  "actions": [{ "action": "homeassistant.turn_off",
    "target": { "entity_id": "switch.boiler" } }],
  "variables": { "easyremote": { "kind": "autoOff", "entity_id": "switch.boiler",
    "ends_at_ms": 1765210000000, "duration_ms": 3600000 } }
}
```

## Native actions with `er_backend` = `tuya` (Smart Life, Tuya cloud OpenAPI)

### Signing (every request)
Headers: `client_id: <access_id>`, `sign: <sign>`, `sign_method: HMAC-SHA256`, `t: <now ms>`,
`access_token: <token or empty>`, `lang: en`, `Content-Type: application/json`.

```
url          = path + ("?" + query params sorted by key, "k=v" joined by "&", unencoded) if any
bodySha256   = lowercase hex SHA-256 of the exact body bytes sent ("" when no body)
stringToSign = METHOD + "\n" + bodySha256 + "\n" + "\n" + url
message      = access_id + access_token + t + stringToSign     (access_token = "" when fetching a token)
sign         = uppercase hex HMAC-SHA256(key = access_secret, message)
```
Responses are `{"success": bool, "result": …, "code": int, "msg": string}`; `success:false` is an error.

### Token
`GET {base}/v1.0/token?grant_type=1` (signed with an empty token) → `result.access_token`, `result.expire_time` (seconds).
Cache it in `er_tuya_token` as `{access_token, expires_at_ms}`; reuse while more than 60 s remain.
On a response with code `1010` or `1011` (token invalid/expired): drop the cache, fetch a new token, retry once.

### Toggle (List + Grid) — needs `tuya.power_code`, or `tuya.ir_hub_id`
- Device: `POST {base}/v1.0/iot-03/devices/{device_id}/commands`
  body `{"commands":[{"code":"<power_code>","value":<true|false>}]}` — the opposite of the row's active state.
  Then `GET {base}/v1.0/iot-03/devices/{device_id}/status` → `result` is `[{code, value}]`;
  the row's `state` = `"on"` when the `power_code` value is `true`, else `"off"`.
- IR air conditioner (`ir_hub_id` present): `POST {base}/v2.0/infrareds/{ir_hub_id}/air-conditioners/{device_id}/command`
  body `{"code":"power","value":<1|0>}`; write `state` `"cool"` (on) or `"off"` — no read-back (IR is one-way).
- No `power_code` and no `ir_hub_id` (curtains, sensors): open the app (deep link) instead.

### Boiler preset (30/60/90/120 min) — needs `tuya.power_code` and `tuya.countdown_code`
`POST …/devices/{device_id}/commands` body
`{"commands":[{"code":"<power_code>","value":true},{"code":"<countdown_code>","value":<N·60>}]}`.
The device itself turns off when its countdown ends. Write `state:"on"`, `ends_at`, `duration_ms` as for Home Assistant.
Without `countdown_code`: open the app.

### Boiler off
`POST …/commands` body `{"commands":[{"code":"<countdown_code>","value":0},{"code":"<power_code>","value":false}]}`
(leave out the countdown entry when there is no `countdown_code`). Write `state:"off"`, `ends_at:null`, `duration_ms:null`.

## Compact list widget
Shows `er_list_devices` (the List widget's devices, ≤ 8) two to a row, with no power pill.
Tapping the icon badge runs the same **Toggle** as the List widget; the badge is coloured when the
device is active and grey otherwise. Tapping the name opens the device (deep link).

## Quick buttons (1x1) — independent of `er_backend`
Both open the app until they are set up; after a tap they show a spinner, then ✓ or ✗ for ~2 s.

### Tami4 Edge: boil water (Strauss cloud, unofficial API — same calls as Home Assistant's `tami4`)
Signing in (SMS code + reCAPTCHA) is **not** implemented; the user supplies a refresh token.
1. If there is no access token with more than 60 s left:
   `POST https://authentication-prod.strauss-group.com/api/v1/auth/token/refresh`
   header `X-Api-Key: <the Tami4 app's client key>`, body `{"refreshToken":"<token>"}` →
   `accessToken` (JWT; its `exp` is the expiry) and `refreshToken` (store it when non-null: it rotates).
   A body containing `Invalid refresh token`, or HTTP 401/403, means a new token must be entered.
2. If `device_id` is not cached: `GET https://swelcustomers.strauss-water.com/api/v1/device`
   (`Authorization: Bearer <accessToken>`) → the first element's `id`.
3. `POST https://swelcustomers.strauss-water.com/api/v1/device/{device_id}/startBoiling` (empty body).
   2xx, or 502 (already boiling), is success. On 401: refresh once and retry.

### TV on (Wake-on-LAN, LG webOS with "Turn on via Wi-Fi" enabled)
Magic packet = 6 × `0xFF` + the 6 MAC bytes × 16 (102 bytes), sent as UDP broadcast to ports 9 and 7,
to every connected interface's broadcast address and to `255.255.255.255`, three times ~120 ms apart.
Only works on the TV's own network; the TV sends no confirmation, so ✓ means "sent".

## Deep link
Tapping a device's open-area opens the app at `easyremote://device?entity=<entity_id>`.
- iOS: append `&homeWidget` (required by `home_widget` so the URL reaches `HomeWidget.widgetClicked`).
- Android: launch `MainActivity` with that URI via `HomeWidgetLaunchIntent` / `actionStartActivity`.

## Widget identifiers (used by Dart `HomeWidget.updateWidget`)
| Widget | Android receiver (qualified) | iOS kind |
|---|---|---|
| List | `com.example.easy_remote.widgets.ListWidgetReceiver` | `ListWidget` |
| Grid | `com.example.easy_remote.widgets.GridWidgetReceiver` | `GridWidget` |
| Boiler | `com.example.easy_remote.widgets.BoilerWidgetReceiver` | `BoilerWidget` |
| Compact list | `com.example.easy_remote.widgets.CompactWidgetReceiver` | — (Android only) |
| Tami4 boil | `com.example.easy_remote.widgets.Tami4WidgetReceiver` | — (Android only) |
| TV on | `com.example.easy_remote.widgets.TvWidgetReceiver` | — (Android only) |

## Appearance (per placed widget, chosen natively — the Flutter app does not write it)
Long-press on a widget opens the platform's widget settings with one choice:
`light` (default, also when nothing is stored), `dark`, or `system` (follows the device's dark mode).

- Android: `WidgetSettingsActivity` (the widget's configuration activity, `reconfigurable`) stores
  `er_theme_<appWidgetId>` in `HomeWidgetPreferences`; the key is removed when the widget is deleted.
- iOS: the widgets use `AppIntentConfiguration` with `WidgetAppearanceIntent.appearance`
  (long-press → Edit Widget); WidgetKit stores the value, nothing is written to the App Group.

## Visual language
Light: background `#F6F7F9`, cards `#FFFFFF`, text `#14161A`, secondary text `#6B7280`.
Dark: background `#14161A`, cards `#23262D`, text `#F4F5F7`, secondary text `#9CA3AF`.
Both: radius 20, active accent `#FF7A1A` (warm orange, boiler/heat), on-state accent `#2F6BFF` (blue).
Hebrew RTL labels.
