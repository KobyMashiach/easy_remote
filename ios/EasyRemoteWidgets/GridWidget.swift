import AppIntents
import SwiftUI
import WidgetKit

struct GridWidgetView: View {
  let entry: DevicesEntry
  @Environment(\.widgetFamily) private var family

  private var isLarge: Bool { family == .systemLarge }
  private var maxCards: Int { isLarge ? 6 : 4 }

  var body: some View {
    Group {
      if entry.devices.isEmpty {
        EmptyWidgetView(message: "בחרו מכשירים לווידג׳ט באפליקציה")
      } else {
        let devices = Array(entry.devices.prefix(maxCards))
        let rows = stride(from: 0, to: devices.count, by: 2).map {
          Array(devices[$0..<min($0 + 2, devices.count)])
        }
        let rowCount = isLarge ? 3 : 2
        VStack(spacing: 8) {
          ForEach(0..<rowCount, id: \.self) { r in
            HStack(spacing: 8) {
              if r < rows.count {
                ForEach(rows[r]) { device in
                  GridCard(device: device, compact: !isLarge)
                }
                if rows[r].count == 1 { Color.clear.frame(maxWidth: .infinity) }
              } else {
                Color.clear.frame(maxWidth: .infinity, maxHeight: .infinity)
              }
            }
          }
        }
      }
    }
  }
}

private struct GridCard: View {
  let device: WidgetDevice
  let compact: Bool
  @Environment(\.widgetTheme) private var theme

  var body: some View {
    let accent = DeviceState.accent(icon: device.icon, state: device.state)
    ZStack(alignment: .topTrailing) {
      // Whole card = toggle.
      IntentOrLink(
        intent: ToggleDeviceIntent(entityId: device.entityId),
        opensApp: device.toggleOpensApp,
        url: DeepLink.device(device.entityId)
      ) {
        cardBody(accent: accent)
      }

      // Small "open" affordance = deep link (sibling, not nested in the Button).
      Link(destination: DeepLink.device(device.entityId)) {
        Image(systemName: "arrow.up.left.square.fill")
          .font(.system(size: compact ? 16 : 18, weight: .semibold))
          .foregroundStyle(theme.secondary.opacity(0.7))
          .frame(width: 30, height: 30)
          .contentShape(Rectangle())
      }
      .padding(4)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }

  @ViewBuilder
  private func cardBody(accent: Color) -> some View {
    let active = device.isActive
    Group {
      if compact {
        HStack(spacing: 8) {
          DeviceIcon(icon: device.icon, active: active, accent: accent, size: 32)
          VStack(alignment: .leading, spacing: 1) {
            Text(device.name)
              .font(.caption.weight(.semibold))
              .foregroundStyle(theme.text)
              .lineLimit(1)
            Text(DeviceState.label(device.state))
              .font(.caption2.weight(.medium))
              .foregroundStyle(active ? accent : theme.secondary)
              .lineLimit(1)
          }
          Spacer(minLength: 18)
        }
        .padding(.horizontal, 10)
      } else {
        VStack(alignment: .leading, spacing: 4) {
          DeviceIcon(icon: device.icon, active: active, accent: accent, size: 40)
          Spacer(minLength: 0)
          Text(device.name)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(theme.text)
            .lineLimit(1)
          Text(DeviceState.label(device.state))
            .font(.caption.weight(.medium))
            .foregroundStyle(active ? accent : theme.secondary)
            .lineLimit(1)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .background(
      RoundedRectangle(cornerRadius: Palette.cornerRadius, style: .continuous)
        .fill(theme.card)
    )
    .overlay(
      RoundedRectangle(cornerRadius: Palette.cornerRadius, style: .continuous)
        .strokeBorder(active ? accent.opacity(0.35) : Color.clear, lineWidth: 1.5)
    )
    .contentShape(RoundedRectangle(cornerRadius: Palette.cornerRadius, style: .continuous))
  }
}

struct GridWidget: Widget {
  var body: some WidgetConfiguration {
    AppIntentConfiguration(
      kind: WidgetKinds.grid,
      intent: WidgetAppearanceIntent.self,
      provider: DevicesProvider(key: WidgetKeys.gridDevices, limit: 6)
    ) { entry in
      GridWidgetView(entry: entry).easyRemoteWidgetChrome(entry.appearance)
    }
    .configurationDisplayName("כרטיסי מכשירים")
    .description("רשת של שני טורים — הקשה על כרטיס מפעילה או מכבה.")
    .supportedFamilies([.systemMedium, .systemLarge])
  }
}
