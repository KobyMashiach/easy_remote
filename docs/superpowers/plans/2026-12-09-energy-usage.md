# Energy Usage & Cost Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** kWh and ₪ per day/week/month/year for metered devices (home total + per device), from Tuya cloud statistics with device-log fallback, then Home Assistant recorder statistics.

**Architecture:** New feature `lib/features/energy/` in the project's clean-architecture layout (datasources → repository → use cases → bloc → pages). Pure period/bucket math lives in domain entities. A `BackendEnergyRemoteDataSource` picks Tuya or HA like `BackendDevicesRemoteDataSource` does. Preferences (price, include-in-total) are a small Hive box.

**Tech Stack:** Flutter, flutter_bloc + freezed, hive_ce, dio (`TuyaApi`), slang i18n, go_router.

**Spec:** `docs/superpowers/specs/2026-12-09-energy-usage-design.md`

## Global Constraints

- Default price: **63.52 agorot per kWh incl. VAT**; editable; one price for all periods.
- Week starts **Sunday**. Periods are in the phone's local time.
- Only devices whose consumption is reported (`add_ele` on Tuya; energy sensor on HA). No estimates.
- Number display: kWh with up to 2 decimals; ₪ with 2 decimals.
- Every new string in both `he.i18n.json` and `en.i18n.json`; regenerate with `dart run build_runner build -d`.
- No new chart dependency: bars are drawn with plain widgets in the app's style (`AppColors`, `AppCard`, `AppSpacing`).
- The project is not a git repository: skip commit steps; instead run `flutter analyze lib` (expect "No issues found!") at the end of each task.

## Review Focus

1. Tuya returns a permission/unsupported error (e.g. code 1106 / 28841004 / "uri path invalid" 1108) for statistics → device must fall back to logs, not fail the whole report. (Task 2 test)
2. Logs with `has_next: true` across several pages → all increments summed, none dropped. (Task 2 test)
3. Month view in a 31-day month / February / year boundary (Dec→Jan when pressing "next") → correct bucket count and start dates. (Task 1 test)
4. A device excluded from the total still shows in the list, but the home total and the "partial" flag ignore it. (Task 4 test)
5. Price of 0 or a non-numeric entry in the editor → rejected, previous price kept. (Task 3 test)

---

### Task 1: Domain — periods, buckets, reports, cost

**Files:**
- Create: `lib/features/energy/domain/entities/energy_period.dart`
- Create: `lib/features/energy/domain/entities/usage.dart`
- Test: `test/energy/energy_period_test.dart`

**Interfaces — Produces:**
- `enum EnergyPeriodKind { day, week, month, year }`
- `class EnergyPeriod { final EnergyPeriodKind kind; final DateTime start; }` (start = local midnight / Sunday / 1st / Jan 1)
  - `factory EnergyPeriod.containing(EnergyPeriodKind kind, DateTime at)`
  - `DateTime get end` (exclusive), `EnergyPeriod get previous`, `EnergyPeriod get next`, `bool isCurrent(DateTime now)`
  - `List<DateTime> get bucketStarts` — day: 24 hours; week: 7 days; month: each day; year: 12 months
  - `EnergyResolution get resolution` → `enum EnergyResolution { hour, day, month }`
- `class EnergyBucket { final DateTime start; final double kwh; }`
- `enum UsageSource { statistics, logs, homeAssistant, none }`
- `class DeviceUsage { final String sensorId; final String name; final List<EnergyBucket> buckets; final UsageSource source; final bool partial; double get totalKwh; }`
- `class UsageReport { final EnergyPeriod period; final List<DeviceUsage> devices; final Set<String> excluded; double get totalKwh; bool get partial; }` — totals/partial over devices not in `excluded`.
- `double costShekels(double kwh, double agorotPerKwh)` → `kwh * agorotPerKwh / 100`

- [ ] **Step 1: Write failing tests** in `test/energy/energy_period_test.dart`:
  - `EnergyPeriod.containing(week, DateTime(2026,12,9))` (Wednesday) → `start == DateTime(2026,12,6)`, `end == DateTime(2026,12,13)`, 7 bucketStarts.
  - `containing(month, DateTime(2026,2,15)).bucketStarts.length == 28`; Dec 2026 → 31.
  - `containing(month, DateTime(2026,12,1)).next.start == DateTime(2027,1,1)`; `.previous.start == DateTime(2026,11,1)`.
  - `containing(year, …).bucketStarts.length == 12`, resolution `month`; `day` → 24 buckets, resolution `hour`.
  - `isCurrent(now)` true for the period containing now, false for `previous`.
  - `UsageReport` with devices A=1.5 kWh, B=2.0 kWh partial, `excluded: {B}` → `totalKwh == 1.5`, `partial == false`.
  - `costShekels(10, 63.52) == closeTo(6.352, 1e-9)`.
- [ ] **Step 2:** Run `flutter test test/energy/energy_period_test.dart` — expect FAIL (missing files).
- [ ] **Step 3:** Implement the two files with the interfaces above (plain Dart classes; use `DateTime(y, m, d + n)` arithmetic, never `Duration(days:)`, so DST does not shift midnights).
- [ ] **Step 4:** Run the tests — expect PASS; `flutter analyze lib`.

### Task 2: Tuya energy data source (statistics → logs fallback)

**Files:**
- Create: `lib/features/energy/data/datasources/energy_remote_data_source.dart` (abstract)
- Create: `lib/features/energy/data/datasources/tuya_energy_remote_data_source.dart`
- Test: `test/energy/tuya_energy_test.dart` (use `FakeTuyaCloud`, `ok`, `token` from `test/tuya/tuya_fakes.dart`, wired like `test/tuya/tuya_api_test.dart`)

**Interfaces:**
- Consumes: Task 1 types; `TuyaHome` (`api`, `specs[deviceId]?.dp('add_ele')?.scale`).
- Produces:
  - `abstract class EnergyRemoteDataSource { Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period); }`
  - `class EnergyMeter { final String sensorId; final String name; final String? tuyaDeviceId; }` (in `usage.dart` from Task 1's file is fine — put it in `lib/features/energy/domain/entities/usage.dart`)
  - `class TuyaEnergyRemoteDataSource implements EnergyRemoteDataSource { TuyaEnergyRemoteDataSource(TuyaHome home, {DateTime Function()? clock}); }`

Behaviour:
- Statistics (A): resolution `hour` → `GET /v1.0/devices/{id}/statistics/hours?code=add_ele&start_hour=yyyyMMddHH&end_hour=yyyyMMddHH`; `day` → `/statistics/days?…start_day=yyyyMMdd&end_day=yyyyMMdd` (result `{"days": {"20261201": "0.52", …}}`); `month` → `/statistics/months?…start_month=yyyyMM&end_month=yyyyMM` (`{"months": {...}}`; hours → `{"hours": {...}}`). Values are strings of kWh as Tuya reports them; if a value has no decimal point and the DP scale > 0, divide by 10^scale (verify on a real device and keep whichever holds; note it in a comment). Missing keys → 0.
- Any `AppException` from A → remember `deviceId` in a session `Set<String> _noStatistics` and use logs (B).
- Logs (B): `GET /v1.0/devices/{id}/logs` with `type=7`, `codes=add_ele`, `start_time`, `end_time` (ms), `size=100`, then repeat with `start_row_key=<result.current_row_key>` while `result.has_next == true`. Each log `{code, value, event_time}`: value scaled by 10^scale (default 3) = kWh increment, added to the bucket containing `event_time`. Logs only reach back 7 days: `partial = period.start` is before `now - 7 days`.
- Both fail → `DeviceUsage(source: none, partial: true, buckets: zeros)`.

- [ ] **Step 1: Write failing tests:**
  - `days statistics fill month buckets`: route `GET /v1.0/devices/D1/statistics/days` → `ok({'days': {'20261201': '1.25', '20261203': '0.75'}})`; month Dec 2026 → 31 buckets, bucket[0]=1.25, bucket[1]=0, bucket[2]=0.75, total 2.0, source `statistics`, partial false.
  - `permission error falls back to logs`: statistics route → `{'success': false, 'code': 1106, 'msg': 'permission deny'}`; logs route returns two pages (`has_next: true, current_row_key: 'k1'` then `has_next: false`) with values `120` and `80` (scale 3) inside the week → total `closeTo(0.2, 1e-9)`, source `logs`; the second request carries `start_row_key=k1`; a second `usage()` call for the same device does not call statistics again.
  - `logs for a month older than 7 days are partial`: clock = 2026-12-09, period = Nov 2026 → `partial == true`.
  - `both fail → none`: no routes → source `none`, partial true, total 0.
- [ ] **Step 2:** Run `flutter test test/energy/tuya_energy_test.dart` — expect FAIL.
- [ ] **Step 3:** Implement.
- [ ] **Step 4:** Tests PASS; `flutter analyze lib`.

### Task 3: Preferences — price, include-in-total, HA energy sensor link

**Files:**
- Create: `lib/features/energy/data/datasources/energy_prefs_local_data_source.dart`
- Modify: `lib/features/devices/data/models/device_settings_model.dart` (add `@HiveField(4) @JsonKey(name: 'energy_sensor_id') String? energySensorId`), regenerate (`dart run build_runner build -d`)
- Modify: `lib/features/devices/presentation/widgets/device_settings_sheet.dart` — third picker row "חיישן צריכה (kWh)" using `_pickSensor(..., {'kWh', 'Wh'}, ..., (id) => settings.copyWith(energySensorId: id))`, shown only when not Tuya (`!ActiveBackend.isTuya`).
- Test: `test/energy/energy_prefs_test.dart`

**Interfaces — Produces:**
- `abstract class EnergyPrefsLocalDataSource { double get agorotPerKwh; Future<void> setAgorotPerKwh(double v); Set<String> get excluded; Future<void> setIncluded(String sensorId, bool included); }`
- `class HiveEnergyPrefsLocalDataSource` (box `energyPrefsBox`, `Box<dynamic>`, opened lazily like `HiveTuyaSpecStore`), `class MemoryEnergyPrefsLocalDataSource` for tests.
- `static const defaultAgorotPerKwh = 63.52;`
- `double? parsePrice(String input)` — accepts `"63.52"` and `"63,52"`, returns null for empty, non-numeric, ≤ 0 or > 1000.

- [ ] **Step 1: Failing tests:** default price 63.52; `setAgorotPerKwh(70)` → 70; `setIncluded('s1', false)` → `excluded == {'s1'}`, then `true` → empty; `parsePrice('63,52') == 63.52`, `parsePrice('0') == null`, `parsePrice('abc') == null`, `parsePrice('') == null`.
- [ ] **Step 2:** Run `flutter test test/energy/energy_prefs_test.dart` — FAIL.
- [ ] **Step 3:** Implement, add the model field and the picker row, regenerate.
- [ ] **Step 4:** Tests PASS; existing tests still pass (`flutter test`); `flutter analyze lib`.

### Task 4: Repository, meter discovery, bloc

**Files:**
- Create: `lib/features/energy/domain/repositories/energy_repository.dart`, `lib/features/energy/data/repositories_impl/energy_repository_impl.dart`
- Create: `lib/features/energy/domain/usecases/find_meters_usecase.dart`, `get_usage_report_usecase.dart`
- Create: `lib/features/energy/data/datasources/backend_energy_remote_data_source.dart` (delegates to Tuya or HA by `ActiveBackend.isTuya`; HA side is a stub returning `source: none` until Task 6)
- Create: `lib/features/energy/presentation/bloc/energy_bloc.dart` (freezed, same style as `boiler_bloc.dart`)
- Modify: `lib/core/main_imports/repository_providers.dart` (register `EnergyRepository`)
- Test: `test/energy/energy_bloc_test.dart`

**Interfaces:**
- Consumes: Tasks 1–3; `DevicesState.entities`, `DevicesState.settings`.
- Produces:
  - `List<EnergyMeter> findMeters(Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings)` — Tuya: every entity whose id ends with `_add_ele` (name = friendly name without the trailing sensor label → use the device's switch entity name when one shares `tuya_device_id`, else the sensor's name); HA: every `settings[x].energySensorId` (name = the linked device's name) plus every `sensor` with `device_class == 'energy'`, unit `kWh`/`Wh`, `state_class` `total`/`total_increasing`; de-duplicated by `sensorId`.
  - `EnergyMeter? meterFor(String entityId, entities, settings)` — for a device page: Tuya → `sensor.<objectId>_add_ele` of the same `tuya_device_id`, else via `settings.powerSensorId`'s `tuya_device_id`; HA → `settings.energySensorId`.
  - `EnergyRepository { Future<UsageReport> report(List<EnergyMeter> meters, EnergyPeriod period); EnergyPrefsLocalDataSource get prefs; }` — fetches meters in parallel (`Future.wait`), caches per `(sensorId, period.start, kind)` for the session except the current period.
  - `EnergyBloc` events: `init(List<EnergyMeter> meters, {EnergyPeriodKind kind = month})`, `setKind(kind)`, `previous()`, `next()` (no-op past the current period), `toggleIncluded(sensorId)`, `setPrice(double)`. State: `loading | loaded | errorMessage`, each carrying `EnergyPeriod period, UsageReport? report, double agorotPerKwh`.
- [ ] **Step 1: Failing tests:** `findMeters` picks `sensor.tuya_d1_add_ele` named after `switch.tuya_d1`; ignores a `W` sensor; `meterFor('switch.tuya_d1')` → that meter. Bloc (fake repository): init → loaded with month report; `next()` on current period keeps the period; `toggleIncluded('s2')` → `report.excluded` contains it and `totalKwh` drops; `setPrice(70)` persists to prefs.
- [ ] **Step 2:** Run `flutter test test/energy/energy_bloc_test.dart` — FAIL.
- [ ] **Step 3:** Implement, register the repository, run build_runner for freezed.
- [ ] **Step 4:** Tests PASS; `flutter analyze lib`.

### Task 5: UI — usage screen, device screen, boiler card, settings rows, strings

**Files:**
- Create: `lib/features/energy/presentation/pages/energy_page.dart` (home: period pills day/week/month/year via `ChoicePills`, ‹ › arrows with the period label, big total ₪ + kWh, "עד עכשיו" chip when current, "חלקי" note when partial, bars, then device rows with share %, ₪, kWh and an include switch)
- Create: `lib/features/energy/presentation/pages/energy_device_page.dart` (same header + bars for one meter)
- Create: `lib/features/energy/presentation/widgets/energy_bars.dart` (`EnergyBars({required List<EnergyBucket> buckets, required EnergyResolution resolution})`, plain `Row` of `AnimatedContainer`s, labels every few buckets)
- Create: `lib/features/energy/presentation/widgets/energy_summary_card.dart` (today ₪ and this month ₪ for one meter; taps to the device page)
- Create: `lib/features/energy/presentation/widgets/price_sheet.dart` (text field, `parsePrice`, error text on null)
- Modify: `lib/core/utils/routing/routing.dart` + `app_router.dart` — child routes `energy` and `energy/device?sensor=<id>` under `/home`
- Modify: `lib/features/settings/presentation/pages/settings_page.dart` — new section "חשמל" with rows "צריכת חשמל" (opens energy page) and "מחיר לקוט״ש" (value `63.52 אג׳`, opens price sheet)
- Modify: `lib/features/devices/presentation/pages/boiler_view.dart` and `switch_view.dart` — `EnergySummaryCard` when `meterFor(...)` is non-null
- Modify: `lib/core/utils/i18n/he.i18n.json`, `en.i18n.json` — new `energy` section: title "צריכת חשמל"/"Energy use", periods יום/שבוע/חודש/שנה, `soFar` "עד עכשיו", `partial` "נתונים חלקיים — יש היסטוריה רק לשבוע האחרון", `noData` "אין נתוני צריכה", `enableStats` hint ("כדי לראות חודשים ושנים, הפעילו בפרויקט ב-Tuya IoT Platform את שירות Data Statistics / Device Statistics"), `price` "מחיר לקוט״ש", `priceUnit` "אג׳ לקוט״ש כולל מע״מ", `priceInvalid`, `includeInTotal` "לכלול בסה״כ", `today` "היום", `thisMonth` "החודש", `kwh` "קוט״ש", `empty` "אין מכשירים שמודדים צריכה".
- Test: `test/energy/energy_page_test.dart` (widget test with a fake repository, like `test/widgets/connection_page_test.dart`)

- [ ] **Step 1: Failing widget test:** pumping `EnergyPage` with a report of 10 kWh at 63.52 shows `₪6.35` and `10 קוט״ש`; tapping "שבוע" shows 7 bars; a partial report shows the partial note; zero meters shows the empty state.
- [ ] **Step 2:** Run `flutter test test/energy/energy_page_test.dart` — FAIL.
- [ ] **Step 3:** Implement; regenerate slang.
- [ ] **Step 4:** Tests PASS; full `flutter test`; `flutter analyze lib`.
- [ ] **Step 5:** Run the app (`./run.sh` or `flutter run`) against the real Smart Life account and check the boiler: does statistics answer, or does it fall back to logs? Record the outcome and the value-scale finding in the Tuya data source comment.

### Task 6: Home Assistant recorder statistics

**Files:**
- Create: `lib/features/energy/data/datasources/ha_energy_remote_data_source.dart`
- Modify: `backend_energy_remote_data_source.dart` (replace stub), `repository_providers.dart`
- Test: `test/energy/ha_energy_test.dart` (fake `HaWebSocketClient.send`, pattern from `test/network/ha_websocket_client_test.dart`)

**Interfaces:** `HaEnergyRemoteDataSource(HaWebSocketClient ws) implements EnergyRemoteDataSource`. Sends `{'type': 'recorder/statistics_during_period', 'start_time': period.start.toUtc().toIso8601String(), 'end_time': period.end.toUtc()…, 'statistic_ids': [sensorId], 'period': 'hour'|'day'|'month', 'types': ['change'], 'units': {'energy': 'kWh'}}`; result `{sensorId: [{start: <ms or iso>, change: 0.4}, …]}` → buckets by local start. Source `homeAssistant`, partial false.

- [ ] **Step 1: Failing tests:** day-period result with two entries maps into the right hour buckets; `start` given as epoch ms and as ISO both parse; empty result → zeros, source `homeAssistant`.
- [ ] **Step 2:** Run — FAIL. **Step 3:** Implement. **Step 4:** PASS; full `flutter test`; `flutter analyze lib`.
