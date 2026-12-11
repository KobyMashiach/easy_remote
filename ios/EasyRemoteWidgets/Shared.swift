import AppIntents
import Foundation
import SwiftUI
import WidgetKit

// MARK: - Contract constants (docs/home_widgets_contract.md)

enum WidgetKeys {
  static let appGroup = "group.com.KHEasyDev.easy_remote"
  static let baseUrls = "er_base_urls"
  static let token = "er_token"
  static let listDevices = "er_list_devices"
  static let gridDevices = "er_grid_devices"
  static let boiler = "er_boiler"
  static let backend = "er_backend"
  static let tuya = "er_tuya"
  static let tuyaToken = "er_tuya_token"
}

/// `er_backend`: which API the native actions call (absent ⇒ Home Assistant).
enum Backend: String {
  case ha
  case tuya
}

enum WidgetKinds {
  static let list = "ListWidget"
  static let grid = "GridWidget"
  static let boiler = "BoilerWidget"
}

/// Colours that are the same in every appearance.
enum Palette {
  static let heat = Color(hex: 0xFF7A1A)
  static let on = Color(hex: 0x2F6BFF)
  static let cornerRadius: CGFloat = 20
}

// MARK: - Appearance (chosen per widget: long-press → Edit Widget)

enum WidgetAppearance: String, AppEnum {
  case light
  case dark
  case system

  static var typeDisplayRepresentation: TypeDisplayRepresentation = "מראה"
  static var caseDisplayRepresentations: [WidgetAppearance: DisplayRepresentation] = [
    .light: "בהיר",
    .dark: "כהה",
    .system: "לפי המכשיר",
  ]
}

/// The configuration of every easyRemote widget. Light is the default, so widgets placed
/// before the setting existed keep their look.
struct WidgetAppearanceIntent: WidgetConfigurationIntent {
  static var title: LocalizedStringResource = "מראה הווידג׳ט"
  static var description = IntentDescription("בחירה בין מראה בהיר, כהה או לפי המכשיר.")

  @Parameter(title: "מראה", default: .light)
  var appearance: WidgetAppearance

  init() {}
}

/// The colours that change between the light and the dark appearance.
struct WidgetTheme {
  let background: Color
  let card: Color
  let text: Color
  let secondary: Color
  let track: Color

  static let light = WidgetTheme(
    background: Color(hex: 0xF6F7F9), card: Color(hex: 0xFFFFFF), text: Color(hex: 0x14161A),
    secondary: Color(hex: 0x6B7280), track: Color(hex: 0xE7E9EE))
  static let dark = WidgetTheme(
    background: Color(hex: 0x14161A), card: Color(hex: 0x23262D), text: Color(hex: 0xF4F5F7),
    secondary: Color(hex: 0x9CA3AF), track: Color(hex: 0x32363F))

  static func resolve(_ appearance: WidgetAppearance, system: ColorScheme) -> WidgetTheme {
    switch appearance {
    case .light: return .light
    case .dark: return .dark
    case .system: return system == .dark ? .dark : .light
    }
  }
}

private struct WidgetThemeKey: EnvironmentKey {
  static let defaultValue = WidgetTheme.light
}

extension EnvironmentValues {
  var widgetTheme: WidgetTheme {
    get { self[WidgetThemeKey.self] }
    set { self[WidgetThemeKey.self] = newValue }
  }
}

extension Color {
  init(hex: UInt32) {
    self.init(
      red: Double((hex >> 16) & 0xFF) / 255,
      green: Double((hex >> 8) & 0xFF) / 255,
      blue: Double(hex & 0xFF) / 255)
  }
}

// MARK: - Models

/// Optional per-row `tuya` object (only when `er_backend` = `tuya`).
struct TuyaRef: Codable, Hashable {
  var deviceId: String
  var powerCode: String?
  var countdownCode: String?
  var irHubId: String?

  enum CodingKeys: String, CodingKey {
    case deviceId = "device_id"
    case powerCode = "power_code"
    case countdownCode = "countdown_code"
    case irHubId = "ir_hub_id"
  }

  init(from decoder: Decoder) throws {
    let c = try decoder.container(keyedBy: CodingKeys.self)
    deviceId = try c.decode(String.self, forKey: .deviceId)
    powerCode = Self.nonEmpty(try? c.decodeIfPresent(String.self, forKey: .powerCode))
    countdownCode = Self.nonEmpty(try? c.decodeIfPresent(String.self, forKey: .countdownCode))
    irHubId = Self.nonEmpty(try? c.decodeIfPresent(String.self, forKey: .irHubId))
  }

  private static func nonEmpty(_ s: String??) -> String? {
    guard let s = s ?? nil, !s.isEmpty else { return nil }
    return s
  }

  /// Toggle can run in the background: a power DP, or an IR air conditioner.
  var canToggle: Bool { powerCode != nil || irHubId != nil }
  /// Boiler presets need both the power DP and the countdown DP.
  var canRunPreset: Bool { powerCode != nil && countdownCode != nil }
}

struct WidgetDevice: Codable, Hashable, Identifiable {
  var entityId: String
  var name: String
  var icon: String
  var state: String
  var tuya: TuyaRef?

  var id: String { entityId }

  enum CodingKeys: String, CodingKey {
    case entityId = "entity_id"
    case name, icon, state, tuya
  }

  init(entityId: String, name: String, icon: String, state: String, tuya: TuyaRef? = nil) {
    self.entityId = entityId
    self.name = name
    self.icon = icon
    self.state = state
    self.tuya = tuya
  }

  init(from decoder: Decoder) throws {
    let c = try decoder.container(keyedBy: CodingKeys.self)
    entityId = try c.decode(String.self, forKey: .entityId)
    name = (try? c.decode(String.self, forKey: .name)) ?? entityId
    icon = (try? c.decode(String.self, forKey: .icon)) ?? "generic"
    state = (try? c.decode(String.self, forKey: .state)) ?? "unknown"
    tuya = try? c.decodeIfPresent(TuyaRef.self, forKey: .tuya)
  }

  var isActive: Bool { DeviceState.isActive(state) }

  /// The toggle button cannot act in the background (Tuya row without power_code / ir_hub_id):
  /// the widget opens the app (deep link) instead.
  var toggleOpensApp: Bool {
    WidgetStore.backend() == .tuya && !(tuya?.canToggle ?? false)
  }
}

struct WidgetBoiler: Codable, Hashable {
  var entityId: String
  var name: String
  var state: String
  var endsAt: Int64?
  var durationMs: Int64?
  var tuya: TuyaRef?

  enum CodingKeys: String, CodingKey {
    case entityId = "entity_id"
    case name, state, tuya
    case endsAt = "ends_at"
    case durationMs = "duration_ms"
  }

  init(
    entityId: String, name: String, state: String, endsAt: Int64?, durationMs: Int64?,
    tuya: TuyaRef? = nil
  ) {
    self.entityId = entityId
    self.name = name
    self.state = state
    self.endsAt = endsAt
    self.durationMs = durationMs
    self.tuya = tuya
  }

  init(from decoder: Decoder) throws {
    let c = try decoder.container(keyedBy: CodingKeys.self)
    entityId = try c.decode(String.self, forKey: .entityId)
    name = (try? c.decode(String.self, forKey: .name)) ?? entityId
    state = (try? c.decode(String.self, forKey: .state)) ?? "unknown"
    endsAt = Self.decodeMillis(c, .endsAt)
    durationMs = Self.decodeMillis(c, .durationMs)
    tuya = try? c.decodeIfPresent(TuyaRef.self, forKey: .tuya)
  }

  /// Presets cannot run in the background (Tuya boiler without power_code + countdown_code).
  var presetOpensApp: Bool {
    WidgetStore.backend() == .tuya && !(tuya?.canRunPreset ?? false)
  }

  /// The power button cannot run in the background (Tuya boiler without power_code).
  var powerOpensApp: Bool {
    WidgetStore.backend() == .tuya && tuya?.powerCode == nil
  }

  /// Dart may encode the numbers as int or double; accept both.
  private static func decodeMillis(_ c: KeyedDecodingContainer<CodingKeys>, _ key: CodingKeys)
    -> Int64?
  {
    if let v = try? c.decodeIfPresent(Int64.self, forKey: key) { return v }
    if let v = try? c.decodeIfPresent(Double.self, forKey: key) { return Int64(v) }
    return nil
  }

  var endDate: Date? {
    guard let endsAt else { return nil }
    return Date(timeIntervalSince1970: TimeInterval(endsAt) / 1000)
  }

  var startDate: Date? {
    guard let end = endDate, let durationMs, durationMs > 0 else { return nil }
    return end.addingTimeInterval(-TimeInterval(durationMs) / 1000)
  }

  /// Timer still running at `date`.
  func isTimerRunning(at date: Date) -> Bool {
    guard let end = endDate else { return false }
    return end > date
  }

  /// Remaining fraction (1 → 0) at `date`; 0 when no timer is running.
  func remainingFraction(at date: Date) -> Double {
    guard let end = endDate, let durationMs, durationMs > 0, end > date else { return 0 }
    let remaining = end.timeIntervalSince(date)
    return min(1, max(0, remaining / (TimeInterval(durationMs) / 1000)))
  }

  /// When the timer ran out the server-side automation has turned the boiler off.
  func displayedActive(at date: Date) -> Bool {
    if let end = endDate, end <= date { return false }
    return DeviceState.isActive(state)
  }
}

enum DeviceState {
  static let inactive: Set<String> = ["off", "closed", "unavailable", "unknown", "idle"]

  static func isActive(_ state: String) -> Bool {
    !inactive.contains(state.lowercased())
  }

  static func label(_ state: String) -> String {
    switch state.lowercased() {
    case "on": return "פועל"
    case "off": return "כבוי"
    case "heat": return "חימום"
    case "cool": return "קירור"
    case "heat_cool", "auto": return "אוטומטי"
    case "dry": return "ייבוש"
    case "fan_only": return "מאוורר"
    case "open": return "פתוח"
    case "opening": return "נפתח"
    case "closed": return "סגור"
    case "closing": return "נסגר"
    case "unavailable": return "לא זמין"
    case "unknown": return "לא ידוע"
    case "idle": return "במנוחה"
    default: return state
    }
  }

  static func accent(icon: String, state: String) -> Color {
    if icon == "boiler" || state.lowercased() == "heat" { return Palette.heat }
    return Palette.on
  }

  static func symbol(_ icon: String) -> String {
    switch icon {
    case "light": return "lightbulb.fill"
    case "switch": return "power"
    case "climate": return "air.conditioner.horizontal.fill"
    case "cover": return "blinds.horizontal.closed"
    case "boiler": return "flame.fill"
    case "fan": return "fan.fill"
    case "plug": return "powerplug.fill"
    default: return "square.grid.2x2.fill"
    }
  }
}

// MARK: - Deep link

enum DeepLink {
  /// `easyremote://device?entity=<id>&homeWidget` — `homeWidget` lets home_widget forward it.
  static func device(_ entityId: String) -> URL {
    var allowed = CharacterSet.urlQueryAllowed
    allowed.remove(charactersIn: "&=+?#/")
    let encoded = entityId.addingPercentEncoding(withAllowedCharacters: allowed) ?? entityId
    return URL(string: "easyremote://device?entity=\(encoded)&homeWidget")
      ?? URL(string: "easyremote://device?homeWidget")!
  }
}

// MARK: - Tuya keys (`er_tuya`, `er_tuya_token`)

struct TuyaCredentials: Codable {
  var baseUrl: String
  var accessId: String
  var accessSecret: String

  enum CodingKeys: String, CodingKey {
    case baseUrl = "base_url"
    case accessId = "access_id"
    case accessSecret = "access_secret"
  }
}

struct TuyaToken {
  var accessToken: String
  var expiresAtMs: Int64
}

// MARK: - App Group store

enum WidgetStore {
  static var defaults: UserDefaults? { UserDefaults(suiteName: WidgetKeys.appGroup) }

  private static func string(_ key: String) -> String? {
    defaults?.string(forKey: key)
  }

  static func baseUrls() -> [String] {
    guard let raw = string(WidgetKeys.baseUrls), let data = raw.data(using: .utf8),
      let list = try? JSONDecoder().decode([String].self, from: data)
    else { return [] }
    return list.map { $0.hasSuffix("/") ? String($0.dropLast()) : $0 }.filter { !$0.isEmpty }
  }

  static func token() -> String? {
    guard let t = string(WidgetKeys.token), !t.isEmpty else { return nil }
    return t
  }

  static func backend() -> Backend {
    guard let raw = string(WidgetKeys.backend)?.trimmingCharacters(in: .whitespaces).lowercased(),
      let b = Backend(rawValue: raw)
    else { return .ha }
    return b
  }

  /// The active backend has what it needs to call its API.
  static func isConfigured() -> Bool {
    switch backend() {
    case .ha: return token() != nil
    case .tuya: return tuyaCredentials() != nil
    }
  }

  static func tuyaCredentials() -> TuyaCredentials? {
    guard let raw = string(WidgetKeys.tuya), let data = raw.data(using: .utf8),
      let c = try? JSONDecoder().decode(TuyaCredentials.self, from: data),
      !c.accessId.isEmpty, !c.accessSecret.isEmpty
    else { return nil }
    var base = c.baseUrl.trimmingCharacters(in: .whitespaces)
    while base.hasSuffix("/") { base.removeLast() }
    guard !base.isEmpty else { return nil }
    return TuyaCredentials(baseUrl: base, accessId: c.accessId, accessSecret: c.accessSecret)
  }

  static func tuyaToken() -> TuyaToken? {
    guard let raw = string(WidgetKeys.tuyaToken), let data = raw.data(using: .utf8),
      let obj = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
      let token = obj["access_token"] as? String, !token.isEmpty,
      let expires = obj["expires_at_ms"] as? NSNumber
    else { return nil }
    return TuyaToken(accessToken: token, expiresAtMs: expires.int64Value)
  }

  static func setTuyaToken(_ token: TuyaToken) {
    let obj: [String: Any] = [
      "access_token": token.accessToken, "expires_at_ms": NSNumber(value: token.expiresAtMs),
    ]
    if let out = encode(obj) { defaults?.set(out, forKey: WidgetKeys.tuyaToken) }
  }

  static func clearTuyaToken() {
    defaults?.removeObject(forKey: WidgetKeys.tuyaToken)
  }

  static func devices(_ key: String, limit: Int) -> [WidgetDevice] {
    guard let raw = string(key), let data = raw.data(using: .utf8),
      let list = try? JSONDecoder().decode([WidgetDevice].self, from: data)
    else { return [] }
    return Array(list.prefix(limit))
  }

  static func boiler() -> WidgetBoiler? {
    guard let raw = string(WidgetKeys.boiler), let data = raw.data(using: .utf8) else { return nil }
    return try? JSONDecoder().decode(WidgetBoiler.self, from: data)
  }

  /// Updates the `state` of `entityId` inside a device-list key, keeping every other field
  /// (including ones this extension does not know about) untouched.
  @discardableResult
  static func setDeviceState(_ state: String, entityId: String, inKey key: String) -> Bool {
    guard let raw = string(key), let data = raw.data(using: .utf8),
      var list = (try? JSONSerialization.jsonObject(with: data)) as? [[String: Any]]
    else { return false }
    var changed = false
    for i in list.indices where list[i]["entity_id"] as? String == entityId {
      list[i]["state"] = state
      changed = true
    }
    guard changed, let out = encode(list) else { return false }
    defaults?.set(out, forKey: key)
    return true
  }

  /// Patches `er_boiler`. Pass `.some(nil)` to write an explicit JSON `null`.
  static func patchBoiler(state: String, endsAt: Int64?, durationMs: Int64?) {
    guard let raw = string(WidgetKeys.boiler), let data = raw.data(using: .utf8),
      var obj = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
    else { return }
    obj["state"] = state
    obj["ends_at"] = endsAt.map { NSNumber(value: $0) } ?? NSNull()
    obj["duration_ms"] = durationMs.map { NSNumber(value: $0) } ?? NSNull()
    if let out = encode(obj) { defaults?.set(out, forKey: WidgetKeys.boiler) }
  }

  private static func encode(_ obj: Any) -> String? {
    guard let data = try? JSONSerialization.data(withJSONObject: obj, options: [.withoutEscapingSlashes])
    else { return nil }
    return String(data: data, encoding: .utf8)
  }
}

// MARK: - Home Assistant REST client

enum HAError: Error {
  case notConfigured
  case unreachable
  case http(Int)
}

/// One flow (e.g. "toggle") = one client: the first base URL that answers is reused for the
/// following calls of the same flow.
final class HAClient {
  private let bases: [String]
  private let token: String
  private var chosenBase: String?
  private let session: URLSession

  init() throws {
    let bases = WidgetStore.baseUrls()
    guard !bases.isEmpty, let token = WidgetStore.token() else { throw HAError.notConfigured }
    self.bases = bases
    self.token = token
    let config = URLSessionConfiguration.ephemeral
    config.timeoutIntervalForRequest = 4
    config.timeoutIntervalForResource = 12
    config.waitsForConnectivity = false
    config.requestCachePolicy = .reloadIgnoringLocalCacheData
    session = URLSession(configuration: config)
  }

  static func encodePath(_ s: String) -> String {
    s.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? s
  }

  @discardableResult
  func send(_ method: String, _ path: String, json: Any? = nil, body: Data? = nil) async throws
    -> (Data, Int)
  {
    var candidates = bases
    if let chosenBase, let i = candidates.firstIndex(of: chosenBase) {
      candidates.remove(at: i)
      candidates.insert(chosenBase, at: 0)
    }
    var payload = body
    if payload == nil, let json {
      payload = try JSONSerialization.data(withJSONObject: json, options: [.withoutEscapingSlashes])
    }
    for base in candidates {
      guard let url = URL(string: base + path) else { continue }
      var req = URLRequest(url: url, timeoutInterval: 4)
      req.httpMethod = method
      req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
      req.setValue("application/json", forHTTPHeaderField: "Accept")
      if let payload {
        req.httpBody = payload
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
      }
      do {
        let (data, response) = try await session.data(for: req)
        guard let http = response as? HTTPURLResponse else { continue }
        chosenBase = base
        return (data, http.statusCode)
      } catch {
        continue  // unreachable / timeout → next base URL
      }
    }
    throw HAError.unreachable
  }

  func callService(_ service: String, entityId: String) async throws {
    let (_, status) = try await send(
      "POST", "/api/services/homeassistant/\(service)", json: ["entity_id": entityId])
    guard (200..<300).contains(status) else { throw HAError.http(status) }
  }

  func state(of entityId: String) async throws -> String {
    let (data, status) = try await send("GET", "/api/states/\(Self.encodePath(entityId))")
    guard (200..<300).contains(status),
      let obj = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
      let state = obj["state"] as? String
    else { throw HAError.http(status) }
    return state
  }
}

// MARK: - Auto-off automation (must match Dart `AutoOffAutomation`)

struct AutoOffAutomation: Encodable {
  struct Trigger: Encodable {
    let trigger = "time"
    let at: String
  }
  struct Condition: Encodable {
    let condition = "template"
    let value_template: String
  }
  struct Target: Encodable { let entity_id: String }
  struct Action: Encodable {
    let action = "homeassistant.turn_off"
    let target: Target
  }
  struct Meta: Encodable {
    let kind = "autoOff"
    let entity_id: String
    let ends_at_ms: Int64
    let duration_ms: Int64
  }
  struct Variables: Encodable { let easyremote: Meta }

  let id: String
  let alias: String
  let description = "Created by easyRemote"
  let mode = "single"
  let triggers: [Trigger]
  let conditions: [Condition]
  let actions: [Action]
  let variables: Variables

  static func id(for entityId: String) -> String {
    "easyremote_autooff_" + entityId.replacingOccurrences(of: ".", with: "_")
  }

  init(entityId: String, end: Date, durationMs: Int64) {
    let time = DateFormatter()
    time.locale = Locale(identifier: "en_US_POSIX")
    time.timeZone = TimeZone.current
    time.calendar = Calendar(identifier: .gregorian)
    time.dateFormat = "HH:mm:ss"
    let day = DateFormatter()
    day.locale = Locale(identifier: "en_US_POSIX")
    day.timeZone = TimeZone.current
    day.calendar = Calendar(identifier: .gregorian)
    day.dateFormat = "yyyy-MM-dd"

    id = Self.id(for: entityId)
    alias = "easyRemote · auto-off · \(entityId)"
    triggers = [Trigger(at: time.string(from: end))]
    conditions = [
      Condition(value_template: "{{ now().strftime('%Y-%m-%d') == '\(day.string(from: end))' }}")
    ]
    actions = [Action(target: Target(entity_id: entityId))]
    variables = Variables(
      easyremote: Meta(
        entity_id: entityId,
        ends_at_ms: Int64((end.timeIntervalSince1970 * 1000).rounded()),
        duration_ms: durationMs))
  }

  func jsonData() throws -> Data {
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.withoutEscapingSlashes]
    return try encoder.encode(self)
  }
}

// MARK: - Shared views

struct DeviceIcon: View {
  let icon: String
  let active: Bool
  let accent: Color
  var size: CGFloat = 36
  @Environment(\.widgetTheme) private var theme

  var body: some View {
    ZStack {
      Circle().fill(active ? accent.opacity(0.14) : theme.background)
      Image(systemName: DeviceState.symbol(icon))
        .font(.system(size: size * 0.45, weight: .semibold))
        .foregroundStyle(active ? accent : theme.secondary)
    }
    .frame(width: size, height: size)
  }
}

struct EmptyWidgetView: View {
  let message: String
  @Environment(\.widgetTheme) private var theme

  var body: some View {
    VStack(spacing: 6) {
      Image(systemName: "house.fill").font(.title2).foregroundStyle(Palette.on)
      Text(message)
        .font(.footnote)
        .multilineTextAlignment(.center)
        .foregroundStyle(theme.secondary)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}

/// A background App Intent button, or — when the action cannot run in the background (Tuya row
/// missing the needed codes) — a deep link that opens the app with the same label.
struct IntentOrLink<Intent: AppIntent, Label: View>: View {
  let intent: Intent
  let opensApp: Bool
  let url: URL
  @ViewBuilder let label: () -> Label

  var body: some View {
    if opensApp {
      Link(destination: url) { label() }
    } else {
      Button(intent: intent) { label() }
        .buttonStyle(.plain)
    }
  }
}

/// Resolves the widget's appearance against the device's colour scheme and hands the result
/// to every view inside through `\.widgetTheme`.
private struct WidgetChrome: ViewModifier {
  let appearance: WidgetAppearance
  @Environment(\.colorScheme) private var colorScheme

  func body(content: Content) -> some View {
    let theme = WidgetTheme.resolve(appearance, system: colorScheme)
    content
      .environment(\.widgetTheme, theme)
      .environment(\.layoutDirection, .rightToLeft)
      .containerBackground(for: .widget) { theme.background }
  }
}

extension View {
  /// Common chrome: RTL, contract background, the chosen appearance. Apply it from outside the
  /// widget's root view, so that view reads the theme too.
  func easyRemoteWidgetChrome(_ appearance: WidgetAppearance) -> some View {
    modifier(WidgetChrome(appearance: appearance))
  }
}
