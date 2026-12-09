import AppIntents
import Foundation
import WidgetKit

/// Toggle a device from the List / Grid widget (background REST, app not opened).
struct ToggleDeviceIntent: AppIntent {
  static var title: LocalizedStringResource = "החלפת מצב מכשיר"
  static var isDiscoverable: Bool = false

  @Parameter(title: "Entity ID")
  var entityId: String

  init() {}

  init(entityId: String) {
    self.entityId = entityId
  }

  func perform() async throws -> some IntentResult {
    defer {
      WidgetCenter.shared.reloadTimelines(ofKind: WidgetKinds.list)
      WidgetCenter.shared.reloadTimelines(ofKind: WidgetKinds.grid)
    }
    if WidgetStore.backend() == .tuya {
      try await performTuya()
      return .result()
    }
    let client = try HAClient()
    // 1. POST toggle
    try await client.callService("toggle", entityId: entityId)
    // 2. GET the new state (fallback: flip the stored state locally)
    let newState: String
    if let fetched = try? await client.state(of: entityId) {
      newState = fetched
    } else {
      let current =
        (WidgetStore.devices(WidgetKeys.listDevices, limit: 8)
        + WidgetStore.devices(WidgetKeys.gridDevices, limit: 6))
        .first { $0.entityId == entityId }?.state ?? "off"
      newState = DeviceState.isActive(current) ? "off" : "on"
    }
    // 3. Write back into every list that holds this device; re-render (defer).
    WidgetStore.setDeviceState(newState, entityId: entityId, inKey: WidgetKeys.listDevices)
    WidgetStore.setDeviceState(newState, entityId: entityId, inKey: WidgetKeys.gridDevices)
    return .result()
  }

  /// Tuya: power DP command + status read-back, or IR air-conditioner power (one-way).
  /// Rows without power_code / ir_hub_id are rendered as deep links by the widgets, so they
  /// never reach here; a stale tap on one is a no-op (the reload re-renders it as a link).
  private func performTuya() async throws {
    guard
      let device = (WidgetStore.devices(WidgetKeys.listDevices, limit: 8)
        + WidgetStore.devices(WidgetKeys.gridDevices, limit: 6))
        .first(where: { $0.entityId == entityId }),
      let tuya = device.tuya, tuya.canToggle
    else { return }
    let client = try TuyaClient()
    let turnOn = !device.isActive
    let newState: String
    if let hub = tuya.irHubId {
      try await client.sendIrPower(hubId: hub, remoteId: tuya.deviceId, on: turnOn)
      newState = turnOn ? "cool" : "off"
    } else if let code = tuya.powerCode {
      try await client.sendCommands(deviceId: tuya.deviceId, [(code: code, value: turnOn)])
      if let status = try? await client.readStatus(deviceId: tuya.deviceId),
        let value = status[code]
      {
        newState = (value as? Bool) == true ? "on" : "off"
      } else {
        newState = turnOn ? "on" : "off"
      }
    } else {
      return
    }
    WidgetStore.setDeviceState(newState, entityId: entityId, inKey: WidgetKeys.listDevices)
    WidgetStore.setDeviceState(newState, entityId: entityId, inKey: WidgetKeys.gridDevices)
  }
}

/// Boiler preset pill: turn on + server-side auto-off automation after N minutes.
struct BoilerPresetIntent: AppIntent {
  static var title: LocalizedStringResource = "הפעלת בוילר לזמן קצוב"
  static var isDiscoverable: Bool = false

  @Parameter(title: "Minutes")
  var minutes: Int

  init() {}

  init(minutes: Int) {
    self.minutes = minutes
  }

  func perform() async throws -> some IntentResult {
    defer { WidgetCenter.shared.reloadTimelines(ofKind: WidgetKinds.boiler) }
    guard let boiler = WidgetStore.boiler(), minutes > 0 else { return .result() }
    let durationMs = Int64(minutes) * 60_000
    let now = Date()
    let end = now.addingTimeInterval(TimeInterval(minutes * 60))

    if WidgetStore.backend() == .tuya {
      // The device turns itself off when its countdown DP ends. Boilers without a countdown
      // DP get deep-link pills in the widget instead of this intent.
      guard let tuya = boiler.tuya, let power = tuya.powerCode, let countdown = tuya.countdownCode
      else { return .result() }
      try await TuyaClient().sendCommands(
        deviceId: tuya.deviceId,
        [(code: power, value: true), (code: countdown, value: minutes * 60)])
      WidgetStore.patchBoiler(
        state: "on", endsAt: Int64((end.timeIntervalSince1970 * 1000).rounded()),
        durationMs: durationMs)
      return .result()
    }

    let client = try HAClient()

    // 1. turn_on
    try await client.callService("turn_on", entityId: boiler.entityId)
    // 2. create/replace the auto-off automation
    let automation = AutoOffAutomation(entityId: boiler.entityId, end: end, durationMs: durationMs)
    let (_, status) = try await client.send(
      "POST",
      "/api/config/automation/config/\(HAClient.encodePath(automation.id))",
      body: try automation.jsonData())
    // 3. persist the timer (even if the automation failed the boiler is on; keep the state honest)
    if (200..<300).contains(status) {
      WidgetStore.patchBoiler(
        state: "on", endsAt: automation.variables.easyremote.ends_at_ms, durationMs: durationMs)
    } else {
      WidgetStore.patchBoiler(state: "on", endsAt: nil, durationMs: nil)
      throw HAError.http(status)
    }
    return .result()
  }
}

/// Boiler status button: on → off (and drop the auto-off automation); off → on (no timer).
struct BoilerPowerIntent: AppIntent {
  static var title: LocalizedStringResource = "הפעלה / כיבוי בוילר"
  static var isDiscoverable: Bool = false

  init() {}

  func perform() async throws -> some IntentResult {
    defer { WidgetCenter.shared.reloadTimelines(ofKind: WidgetKinds.boiler) }
    guard let boiler = WidgetStore.boiler() else { return .result() }

    if WidgetStore.backend() == .tuya {
      // Boilers without a power DP get a deep-link button in the widget instead.
      guard let tuya = boiler.tuya, let power = tuya.powerCode else { return .result() }
      let client = try TuyaClient()
      if boiler.displayedActive(at: Date()) {
        var commands: [(code: String, value: Any)] = []
        if let countdown = tuya.countdownCode { commands.append((code: countdown, value: 0)) }
        commands.append((code: power, value: false))
        try await client.sendCommands(deviceId: tuya.deviceId, commands)
        WidgetStore.patchBoiler(state: "off", endsAt: nil, durationMs: nil)
      } else {
        try await client.sendCommands(deviceId: tuya.deviceId, [(code: power, value: true)])
        WidgetStore.patchBoiler(state: "on", endsAt: nil, durationMs: nil)
      }
      return .result()
    }

    let client = try HAClient()

    if boiler.displayedActive(at: Date()) {
      // 1. turn_off
      try await client.callService("turn_off", entityId: boiler.entityId)
      // 2. delete the auto-off automation (404 is fine)
      let id = AutoOffAutomation.id(for: boiler.entityId)
      _ = try? await client.send(
        "DELETE", "/api/config/automation/config/\(HAClient.encodePath(id))")
      // 3. persist
      WidgetStore.patchBoiler(state: "off", endsAt: nil, durationMs: nil)
    } else {
      try await client.callService("turn_on", entityId: boiler.entityId)
      WidgetStore.patchBoiler(state: "on", endsAt: nil, durationMs: nil)
    }
    return .result()
  }
}
