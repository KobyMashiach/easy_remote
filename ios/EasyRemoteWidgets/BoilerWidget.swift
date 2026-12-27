import AppIntents
import SwiftUI
import WidgetKit

struct BoilerEntry: TimelineEntry {
  let date: Date
  let boiler: WidgetBoiler?
  var appearance: WidgetAppearance = .light
}

struct BoilerProvider: AppIntentTimelineProvider {
  static let sample = WidgetBoiler(
    entityId: "switch.boiler", name: "בוילר", state: "on",
    endsAt: Int64((Date().timeIntervalSince1970 + 45 * 60) * 1000), durationMs: 3_600_000)

  func placeholder(in context: Context) -> BoilerEntry {
    BoilerEntry(date: Date(), boiler: Self.sample)
  }

  func snapshot(for configuration: WidgetAppearanceIntent, in context: Context) async
    -> BoilerEntry
  {
    let boiler = WidgetStore.boiler()
    return BoilerEntry(
      date: Date(), boiler: boiler ?? (context.isPreview ? Self.sample : nil),
      appearance: configuration.appearance)
  }

  func timeline(for configuration: WidgetAppearanceIntent, in context: Context) async
    -> Timeline<BoilerEntry>
  {
    let now = Date()
    let appearance = configuration.appearance
    let boiler = WidgetStore.boiler()
    var entries = [BoilerEntry(date: now, boiler: boiler, appearance: appearance)]
    if let boiler, let end = boiler.endDate, end > now {
      // One entry per minute keeps the ring fraction fresh even when the system does not
      // animate the custom ProgressViewStyle, plus one at `ends_at` to reset the widget.
      var t = now.addingTimeInterval(60)
      while t < end && entries.count < 240 {
        entries.append(BoilerEntry(date: t, boiler: boiler, appearance: appearance))
        t = t.addingTimeInterval(60)
      }
      entries.append(BoilerEntry(date: end, boiler: boiler, appearance: appearance))
    }
    return Timeline(entries: entries, policy: .never)
  }
}

// MARK: - Ring

/// Circular ring for `ProgressView(timerInterval:countsDown:)`. When the system provides a live
/// fraction it is used; otherwise the entry's fraction (updated every minute) is drawn.
struct RingProgressStyle: ProgressViewStyle {
  let fallback: Double
  let tint: Color
  let track: Color
  let lineWidth: CGFloat

  func makeBody(configuration: Configuration) -> some View {
    let fraction = configuration.fractionCompleted ?? fallback
    ZStack {
      Circle().stroke(track, lineWidth: lineWidth)
      Circle()
        .trim(from: 0, to: max(0, min(1, fraction)))
        .stroke(tint, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
        .rotationEffect(.degrees(-90))
    }
  }
}

struct BoilerRing: View {
  let boiler: WidgetBoiler
  let date: Date
  let diameter: CGFloat
  @Environment(\.widgetTheme) private var theme

  var body: some View {
    let running = boiler.isTimerRunning(at: date)
    let lineWidth = diameter * 0.09
    ZStack {
      if running, let start = boiler.startDate, let end = boiler.endDate {
        ProgressView(timerInterval: start...end, countsDown: true) {
          EmptyView()
        } currentValueLabel: {
          EmptyView()
        }
        .progressViewStyle(
          RingProgressStyle(
            fallback: boiler.remainingFraction(at: date), tint: Palette.heat, track: theme.track,
            lineWidth: lineWidth))
      } else {
        Circle().stroke(theme.track, lineWidth: lineWidth)
      }

      VStack(spacing: 2) {
        if running, let end = boiler.endDate {
          countdown(end: end)
        } else {
          Text("00:00:00")
            .font(.system(size: diameter * 0.15, weight: .bold, design: .rounded))
            .monospacedDigit()
            .foregroundStyle(theme.secondary)
        }
        Text(running ? "נותר" : "ללא טיימר")
          .font(.system(size: diameter * 0.08, weight: .medium))
          .foregroundStyle(theme.secondary)
      }
      .padding(lineWidth * 1.5)
    }
    .frame(width: diameter, height: diameter)
  }

  /// `Text(timerInterval:)` renders H:MM:SS; prefix a "0" (all presets are < 10h) to get HH:MM:SS.
  @ViewBuilder
  private func countdown(end: Date) -> some View {
    let remaining = end.timeIntervalSince(date)
    let live = Text(timerInterval: date...end, countsDown: true, showsHours: true)
    (remaining < 36_000 ? Text("0") + live : live)
      .font(.system(size: diameter * 0.15, weight: .bold, design: .rounded))
      .monospacedDigit()
      .multilineTextAlignment(.center)
      .lineLimit(1)
      .minimumScaleFactor(0.6)
      .foregroundStyle(theme.text)
      .environment(\.layoutDirection, .leftToRight)
  }
}

// MARK: - Widget view

struct BoilerWidgetView: View {
  let entry: BoilerEntry
  @Environment(\.widgetTheme) private var theme
  @Environment(\.widgetFamily) private var family

  static let presets = [30, 60, 90, 120]

  var body: some View {
    Group {
      if let boiler = entry.boiler {
        if family == .systemLarge {
          large(boiler)
        } else {
          medium(boiler)
        }
      } else {
        EmptyWidgetView(message: "בחרו את הבוילר לווידג׳ט באפליקציה")
      }
    }
  }

  private func medium(_ boiler: WidgetBoiler) -> some View {
    HStack(spacing: 12) {
      BoilerRing(boiler: boiler, date: entry.date, diameter: 118)
      VStack(alignment: .leading, spacing: 8) {
        header(boiler)
        presetGrid(boiler, columns: 2)
      }
    }
  }

  private func large(_ boiler: WidgetBoiler) -> some View {
    VStack(spacing: 14) {
      header(boiler)
      Spacer(minLength: 0)
      BoilerRing(boiler: boiler, date: entry.date, diameter: 170)
      Spacer(minLength: 0)
      presetGrid(boiler, columns: 4)
    }
  }

  private func header(_ boiler: WidgetBoiler) -> some View {
    let active = boiler.displayedActive(at: entry.date)
    return HStack(spacing: 8) {
      Link(destination: DeepLink.device(boiler.entityId)) {
        HStack(spacing: 6) {
          DeviceIcon(icon: "boiler", active: active, accent: Palette.heat, size: 28)
          Text(boiler.name)
            .font(.subheadline.weight(.bold))
            .foregroundStyle(theme.text)
            .lineLimit(1)
        }
      }
      Spacer(minLength: 0)
      IntentOrLink(
        intent: BoilerPowerIntent(), opensApp: boiler.powerOpensApp,
        url: DeepLink.device(boiler.entityId)
      ) {
        HStack(spacing: 4) {
          Image(systemName: "power").font(.caption.weight(.bold))
          Text(active ? "פועל" : "כבוי").font(.caption.weight(.bold))
        }
        .foregroundStyle(active ? .white : theme.secondary)
        .padding(.horizontal, 10)
        .frame(height: 28)
        .background(Capsule().fill(active ? Palette.heat : theme.card))
      }
    }
  }

  private func presetGrid(_ boiler: WidgetBoiler, columns: Int) -> some View {
    let rows = stride(from: 0, to: Self.presets.count, by: columns).map {
      Array(Self.presets[$0..<min($0 + columns, Self.presets.count)])
    }
    return VStack(spacing: 6) {
      ForEach(rows, id: \.self) { row in
        HStack(spacing: 6) {
          ForEach(row, id: \.self) { minutes in
            IntentOrLink(
              intent: BoilerPresetIntent(minutes: minutes), opensApp: boiler.presetOpensApp,
              url: DeepLink.device(boiler.entityId)
            ) {
              Text("\(minutes)M")
                .font(.caption.weight(.bold))
                .foregroundStyle(Palette.heat)
                .frame(maxWidth: .infinity)
                .frame(height: 30)
                .background(Capsule().fill(theme.card))
                .environment(\.layoutDirection, .leftToRight)
            }
          }
        }
      }
    }
  }
}

struct BoilerWidget: Widget {
  var body: some WidgetConfiguration {
    AppIntentConfiguration(
      kind: WidgetKinds.boiler, intent: WidgetAppearanceIntent.self, provider: BoilerProvider()
    ) { entry in
      BoilerWidgetView(entry: entry).easyRemoteWidgetChrome(entry.appearance)
    }
    .configurationDisplayName("בוילר")
    .description("הפעלת הבוילר לזמן קצוב עם ספירה לאחור.")
    .supportedFamilies([.systemMedium, .systemLarge])
  }
}
