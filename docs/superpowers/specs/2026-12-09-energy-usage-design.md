# Energy usage & cost history — design

Date: 2026-12-09

## Intent

The user wants to see how much electricity their metered devices consumed
(the boiler is the motivating example) and what it cost in shekels, by
day / week / month / year — for the whole home and per device.

"Metered" means: a device for which Smart Life itself reports consumption
(Tuya data point `add_ele`, already mapped to a `kWh` sensor in
`TuyaEntityMapper._sensors`). Nothing else.

## Goals

- A usage screen with a period switch (day / week / month / year) showing
  kWh and ₪ for the selected period, the whole home on top, then a list of
  metered devices with each one's share.
- A per-device view (reached from the list, and from the device's own page
  — the boiler page in particular) with the same periods and a bar chart
  over the period's buckets (hours→day isn't required; see "Buckets").
- Navigate back in time (previous day / week / month / year) with arrows.
- Cost = kWh × price per kWh. Price is a setting, default **63.52 agorot
  per kWh incl. VAT** (Israel's uniform residential tariff since
  2026-07-01). Editable, because it changes every January and July.

## Non-goals

- No estimates for unmetered devices (IR air conditioners, lights,
  switches without metering). They do not appear.
- No time-of-use tariffs, no fixed monthly charges, no supplier discounts.
- No historical tariff table: the current price applies to every period.
- No home-screen widget for usage.

## Anti-goals

- Showing a number that looks precise but is wrong (e.g. a "year" built
  only from the last 7 days of logs without saying so). When data is
  partial the screen says so.
- A broken/empty screen with no explanation when the Tuya statistics
  service is not authorised for the user's cloud project.

## Data sources (the user picked A + B)

### A — Tuya cloud statistics (primary)

Tuya OpenAPI keeps aggregated statistics for `add_ele`:

- `GET /v1.0/devices/{id}/all-statistic-type` — whether the device has
  statistics for `add_ele`.
- `GET /v1.0/devices/{id}/statistics/days?code=add_ele&start_day=yyyyMMdd&end_day=yyyyMMdd`
- `GET /v1.0/devices/{id}/statistics/months?code=add_ele&start_month=yyyyMM&end_month=yyyyMM`
- `GET /v1.0/devices/{id}/statistics/hours?code=add_ele&start_hour=yyyyMMddHH&end_hour=yyyyMMddHH`
  (for the "day" view's hourly bars, if available)

Year = sum of 12 months. Week = 7 days. The builder must verify against
the live API: range limits per call (split into several calls if needed),
whether values are already in kWh or need the DP's `scale` (use
`spec.dp('add_ele')?.scale`, default 3, as the mapper does), and the
day boundary's time zone (the project's local time zone util exists).

### B — Tuya device logs (fallback, last ~7 days)

`GET /v1.0/devices/{id}/logs?type=7&codes=add_ele&start_time=ms&end_time=ms&size=100`
paged with `last_row_key`/`has_next`. Each `add_ele` report is an
increment; sum increments (scaled) into day/hour buckets.

Used when A fails for a device (permission error / not supported) or
returns nothing. Logs only reach back about a week, so with B only the
day and week views have data; month/year show what exists plus a
"partial — only the last 7 days are available" note.

### Choosing per device

For each metered device: try A; on a Tuya permission / unsupported error,
fall back to B and remember that (in memory for the session). If both fail,
the device row shows "no data" and the screen shows a one-time hint on how
to enable the statistics service in the Tuya IoT platform project.

### Home Assistant backend

When the active backend is Home Assistant, use the recorder's long-term
statistics over WebSocket (`recorder/statistics_during_period`,
`types: ["change"]`, period `hour`/`day`/`month`) for every `sensor` with
`device_class: energy` and unit `kWh`/`Wh`. Same screen, same model.
(Builder's call whether to ship this in the same plan or as a follow-up
task at the end; the Tuya path is the priority.)

## Model

A small domain layer in a new feature `lib/features/energy/`
following the project's clean-architecture layout (datasource →
repository → use cases → bloc → pages):

- `EnergyPeriod` { kind: day|week|month|year, start (local) }
  with `previous`/`next`/`contains(now)`. Week starts Sunday (Israel).
- `EnergyBucket` { start, kWh }
- `DeviceUsage` { entityId, name, buckets, total kWh, source: stats|logs,
  partial: bool }
- `UsageReport` { period, devices, total kWh } — cost computed in
  presentation from the price setting.

Buckets per view: day → 24 hours (if hourly data is unavailable, show the
day total without bars); week → 7 days; month → days; year → 12 months.

## Which energy sensor belongs to a device (my call)

- Tuya: a device's energy sensor is `sensor.tuya_<deviceId>_add_ele` — matched
  by `tuya_device_id`. If the device itself has none but its
  `powerSensorId` (already chosen by the user) belongs to another Tuya
  device that reports `add_ele`, use that device's energy sensor.
- Home Assistant: add `@HiveField(4) energySensorId` to
  `DeviceSettingsModel` and a picker row in `device_settings_sheet`
  (units `kWh`, `Wh`), same pattern as current/power. Adding a nullable
  field with a new index needs no migration (regenerate the adapter).
- The usage screen lists energy sensors themselves (one row per metered
  device), named by the device's friendly name.

## Home total and partial data (my call)

- Home total = sum of the listed metered devices. Each device row has an
  "include in total" toggle (persisted, default on), so a main meter or a
  solar/export sensor can be excluded and nothing is counted twice. On
  HA only sensors with `state_class` `total`/`total_increasing` are listed.
- "Partial" is shown when: a device's data comes from logs (B) and the
  period reaches further back than the logs do; or a device has neither
  source. The home total is partial if any included device is. Days with
  no entry from source A count as 0 and are not flagged (device offline
  = consumed nothing that day).
- The current period is labelled "עד עכשיו" (so far), not partial.

## Settings

- New Hive-backed value: price per kWh in agorot, default 63.52.
- Shown in Settings as "מחיר חשמל לקוט״ש" with an editor sheet.

## UI placement (my call, can be changed)

- Settings tab: a "צריכת חשמל" row opening the usage screen (the dock
  already has four tabs; a fifth is not added).
- Boiler / any device page whose device has an energy sensor: a compact
  "צריכה" card (today + this month in ₪) that opens the per-device view.
- Strings in both `he.i18n.json` and `en.i18n.json` (slang).
- Numbers: kWh with up to 2 decimals, ₪ with 2 decimals.

## Error handling

- Network/API errors surface through the existing `showAppSnack` pattern.
- Loading state per period; results cached in memory per
  (device, period) for the session so switching periods back is instant.

## Testing

- Unit tests: period arithmetic (week boundaries, month lengths, year),
  parsing of statistics responses, log-increment summing with paging,
  fallback A→B decision, cost computation.
- Use the existing `test/tuya/tuya_fakes.dart` style fake API.

## Left to the builder

- Exact chart widget (hand-drawn bars in the app's style are fine; no new
  charting dependency unless clearly worth it).
- Split of API calls to satisfy range limits.
- Whether the HA path lands in this plan or a follow-up.
