import AppIntents
import SwiftUI
import WidgetKit

struct DevicesEntry: TimelineEntry {
  let date: Date
  let devices: [WidgetDevice]
  let configured: Bool
  var appearance: WidgetAppearance = .light
}

/// Shared provider for the List and Grid widgets: reads one App Group key.
struct DevicesProvider: AppIntentTimelineProvider {
  let key: String
  let limit: Int

  static let sample: [WidgetDevice] = [
    WidgetDevice(entityId: "light.living_room", name: "אור סלון", icon: "light", state: "on"),
    WidgetDevice(entityId: "switch.boiler", name: "בוילר", icon: "boiler", state: "off"),
    WidgetDevice(entityId: "climate.bedroom", name: "מזגן חדר שינה", icon: "climate", state: "cool"),
    WidgetDevice(entityId: "cover.kitchen", name: "תריס מטבח", icon: "cover", state: "closed"),
    WidgetDevice(entityId: "fan.office", name: "מאוורר", icon: "fan", state: "off"),
    WidgetDevice(entityId: "switch.plug", name: "שקע", icon: "plug", state: "on"),
  ]

  func placeholder(in context: Context) -> DevicesEntry {
    DevicesEntry(date: Date(), devices: Array(Self.sample.prefix(limit)), configured: true)
  }

  func snapshot(for configuration: WidgetAppearanceIntent, in context: Context) async
    -> DevicesEntry
  {
    let devices = WidgetStore.devices(key, limit: limit)
    if context.isPreview && devices.isEmpty {
      var entry = placeholder(in: context)
      entry.appearance = configuration.appearance
      return entry
    }
    return current(configuration.appearance)
  }

  func timeline(for configuration: WidgetAppearanceIntent, in context: Context) async
    -> Timeline<DevicesEntry>
  {
    // The app (HomeWidget.updateWidget) and the intents trigger reloads.
    Timeline(entries: [current(configuration.appearance)], policy: .never)
  }

  private func current(_ appearance: WidgetAppearance) -> DevicesEntry {
    DevicesEntry(
      date: Date(),
      devices: WidgetStore.devices(key, limit: limit),
      configured: WidgetStore.isConfigured(),
      appearance: appearance)
  }
}

// MARK: - List widget

struct ListWidgetView: View {
  let entry: DevicesEntry
  @Environment(\.widgetTheme) private var theme
  @Environment(\.widgetFamily) private var family

  private var maxRows: Int { family == .systemLarge ? 8 : 3 }

  var body: some View {
    Group {
      if entry.devices.isEmpty {
        EmptyWidgetView(message: "בחרו מכשירים לווידג׳ט באפליקציה")
      } else {
        VStack(alignment: .leading, spacing: family == .systemLarge ? 4 : 6) {
          if family == .systemLarge {
            Text("המכשירים שלי")
              .font(.subheadline.weight(.bold))
              .foregroundStyle(theme.text)
              .frame(maxWidth: .infinity, alignment: .leading)
          }
          ForEach(entry.devices.prefix(maxRows)) { device in
            ListRow(device: device, height: family == .systemLarge ? 31 : 36)
          }
          Spacer(minLength: 0)
        }
      }
    }
  }
}

private struct ListRow: View {
  let device: WidgetDevice
  let height: CGFloat
  @Environment(\.widgetTheme) private var theme

  var body: some View {
    let accent = DeviceState.accent(icon: device.icon, state: device.state)
    HStack(spacing: 10) {
      Link(destination: DeepLink.device(device.entityId)) {
        HStack(spacing: 10) {
          DeviceIcon(icon: device.icon, active: device.isActive, accent: accent, size: height - 6)
          VStack(alignment: .leading, spacing: 0) {
            Text(device.name)
              .font(.subheadline.weight(.semibold))
              .foregroundStyle(theme.text)
              .lineLimit(1)
            Text(DeviceState.label(device.state))
              .font(.caption2)
              .foregroundStyle(device.isActive ? accent : theme.secondary)
              .lineLimit(1)
          }
          Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
      }
      IntentOrLink(
        intent: ToggleDeviceIntent(entityId: device.entityId),
        opensApp: device.toggleOpensApp,
        url: DeepLink.device(device.entityId)
      ) {
        Text(device.isActive ? "פועל" : "כבוי")
          .font(.caption.weight(.bold))
          .foregroundStyle(device.isActive ? .white : theme.secondary)
          .frame(width: 58, height: height - 8)
          .background(
            Capsule().fill(device.isActive ? accent : theme.background))
      }
    }
    .padding(.horizontal, 10)
    .frame(height: height)
    .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(theme.card))
  }
}

struct ListWidget: Widget {
  var body: some WidgetConfiguration {
    AppIntentConfiguration(
      kind: WidgetKinds.list,
      intent: WidgetAppearanceIntent.self,
      provider: DevicesProvider(key: WidgetKeys.listDevices, limit: 8)
    ) { entry in
      ListWidgetView(entry: entry).easyRemoteWidgetChrome(entry.appearance)
    }
    .configurationDisplayName("רשימת מכשירים")
    .description("עד 8 מכשירים עם כפתור הפעלה וכיבוי מהיר.")
    .supportedFamilies([.systemMedium, .systemLarge])
  }
}
