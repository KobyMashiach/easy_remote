# Direct Devices Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a Tami4 water bar and an LG webOS TV by type, and control both from the app without Home Assistant.

**Architecture:** A `direct_devices` feature stores the added devices and exposes them as `HaEntity` objects. `BackendDevicesRemoteDataSource` merges them into the active backend's list and routes their commands to them. Two new device kinds get their own control views.

**Tech Stack:** Flutter, flutter_bloc, hive_ce, dio, dart:io sockets, slang; `webview_flutter` for task 5 only.

**Spec:** docs/superpowers/specs/2026-12-27-direct-devices-design.md

## Global Constraints
- No call for these devices goes through Home Assistant or Tuya.
- Never bypass or solve reCAPTCHA in code.
- The Tami4 refresh token has one copy, `er_tami4` (docs/home_widgets_contract.md), because the native widget rotates it. Never log it, nor the TV's client key.
- Entity ids: `media_player.lg_<id>`, `water_bar.tami4_<id>`.
- All copy goes through slang (`he` base, `en`); regenerate with `dart run slang`. New models are plain classes stored as JSON, so no build_runner run is needed.

## Review Focus
- Smart Life is offline: the added devices still show and work (task 1).
- Phone is away from home: the TV shows as off or unreachable within 3 s, with no endless spinner (task 2).
- The TV's IP address changed: it is found again by MAC / device id and the stored address is updated (task 2).
- Pairing declined or ignored on the TV: a clear message and a retry (task 2).
- The widget rotated the Tami4 token while the app was open: the app re-reads it before each refresh (task 4).

---

### Task 1: Direct device registry in the device list

**Files:**
- Create: `lib/features/direct_devices/domain/entities/direct_device.dart`, `.../data/datasources/direct_devices_local_data_source.dart`, `.../data/datasources/direct_devices_remote_data_source.dart`
- Modify: `backend_devices_remote_data_source.dart`, `device_kind.dart`, `ha_entity.dart`, `devices_bloc.dart`, `device_visuals.dart`, `repository_providers.dart`
- Test: `test/direct_devices/direct_devices_routing_test.dart`

**Interfaces — produces:**
- `enum DirectBrand { tami4, lgWebOs }`; `class DirectDevice { String id; DirectBrand brand; String name; Map<String, Object?> data; String get entityId; }`
- `abstract class DirectDriver { Stream<HaEntity> get changes; Future<HaEntity> read(DirectDevice d); Future<void> call(DirectDevice d, String service, Map<String, dynamic>? data); }`
- `DirectDevicesRemoteDataSource`: `bool owns(String? entityId)`, `add(DirectDevice)`, `remove(String entityId)`, plus the calls `BackendDevicesRemoteDataSource` forwards
- `DeviceKind.tv`, `DeviceKind.waterBar`

- [ ] Failing tests: the list is backend + direct; `callService` on `media_player.lg_x` reaches only the driver; when the backend's `getStates` throws, direct entities are still emitted on `changes`; add and remove survive a reload
- [ ] Implement until they pass, then run `flutter analyze && flutter test`
- [ ] Hide the timer button for direct devices and exclude them from timer, scene and widget pickers
- [ ] Commit

### Task 2: LG webOS client

**Files:**
- Create: `lib/core/webos/webos_client.dart`, `webos_discovery.dart`, `wake_on_lan.dart`, `lib/features/direct_devices/data/drivers/webos_driver.dart`
- Test: `test/direct_devices/webos_client_test.dart` against a local fake `HttpServer` websocket

**Interfaces — produces:**
- `WebOsClient.connect(String host, {String? clientKey}) -> Future<WebOsSession>`: tries `wss://host:3001`, accepting the TV's self-signed certificate for that host only, then `ws://host:3000`
- `WebOsSession`: `clientKey`, `request(String uri, [Map payload])`, `subscribe(uri)`, `button(String name)` through `ssap://com.webos.service.networkinput/getPointerInputSocket`
- `discoverTvs() -> Stream<FoundTv>`: probes ports 3001/3000 on the phone's /24 network, at most 64 at a time. No multicast, which iOS restricts
- `wake(String mac)`: 102-byte packet, broadcast to ports 9 and 7, three times
- Driver services: `turn_on`, `turn_off`, `volume_up`, `volume_down`, `volume_set`, `volume_mute`, `select_source`, `launch_app`, `button`

- [ ] Failing tests: pairing returns and reuses the client key; decline gives `WebOsPairingDeclined`; silence times out at 60 s; an unreachable TV reads as `off` within 3 s; button frame is `type:button\nname:UP\n\n`; magic packet bytes; a changed IP is rediscovered
- [ ] Implement; read the MAC from `ssap://com.webos.service.connectionmanager/getinfo`; pass; commit

### Task 3: Add-device flow and TV remote

**Files:**
- Create: `lib/features/direct_devices/presentation/pages/add_device_page.dart`, `lg_pairing_page.dart`, `lib/features/devices/presentation/pages/tv_view.dart`
- Modify: `dashboard_page.dart`, `add_card_sheet.dart`, `settings_page.dart` (entry shown on both backends), `device_control_page.dart`, i18n JSON, iOS `NSLocalNetworkUsageDescription`
- Test: `test/widgets/add_device_page_test.dart`, `test/widgets/tv_view_test.dart`

- [ ] Failing tests: בר מים -> Tami4 and טלוויזיה -> LG (webOS) are reachable with the Smart Life backend; every remote key sends its button name; arrows and number pad stay left-to-right in RTL
- [ ] Implement the flow: search, choose (or type an IP address), approve on the TV, name, done
- [ ] Implement the remote: power, volume, mute, channels, D-pad with OK, back, home, menu, playback, numbers, colours, inputs, apps
- [ ] Existing Home Assistant import stays as is; pass; commit

### Task 4: Tami4 client and water bar screen

**Files:**
- Create: `lib/core/tami4/tami4_client.dart`, `lib/features/direct_devices/data/drivers/tami4_driver.dart`, `lib/features/devices/presentation/pages/water_bar_view.dart`, `lib/features/direct_devices/presentation/pages/tami4_connect_page.dart`
- Modify: `home_widget_store.dart` (read and write the token, save rotation without clearing the device id)
- Test: `test/direct_devices/tami4_client_test.dart`, `test/widgets/water_bar_view_test.dart`

**Interfaces — produces:** `Tami4Client`: `devices()`, `status(String psn)`, `boil(String id)`, `prepareDrink(String id, String drinkId)`. Endpoints as in docs/home_widgets_contract.md, plus `GET /api/v3/customer/mainPage/{psn}` and `POST /api/v1/device/{id}/prepareDrink/{drinkId}`

- [ ] Failing tests: a rotated token is stored; the token is re-read before refresh; 502 on boil is success; an expired token asks to reconnect; missing filter / UV data hides those rows
- [ ] Implement with token paste as the sign-in; pass; commit

### Task 5: Tami4 sign-in through Strauss' own page

- [ ] Open `https://www.tami4.co.il/login` in a WebView, where the user signs in and Strauss' own reCAPTCHA runs untouched
- [ ] With the user's account, check whether the resulting session is accepted by the bar's API
- [ ] If yes, use it as the main sign-in. If no, remove the WebView and keep token paste. Record the result in the spec; commit

### Task 6: Quick buttons use the added devices, and final checks

- [ ] Replace the token and MAC forms in `shortcuts_section.dart` with the added devices, or a link to add one; adding a TV saves its MAC, removing a device clears its button. Existing saved values keep working
- [ ] `flutter analyze`, `flutter test`, Android debug build and Kotlin tests, iOS arm64 simulator build
- [ ] On the user's phone: pair, every remote key, turn on, boil, prepare a drink
