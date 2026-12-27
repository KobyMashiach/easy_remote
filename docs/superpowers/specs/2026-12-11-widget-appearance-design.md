# Widget appearance setting (light / dark) — design

Date: 2026-12-11

## Intent

The user wants to long-press a home-screen widget, open its settings, and choose
whether that widget is light or dark. Until now all three widgets (List, Grid,
Boiler) were light only, on both platforms, and had no settings at all.

## Goals

- Long-press a widget → the system's own settings entry → choose **light**,
  **dark**, or **follow the device** (switches with the phone's dark mode).
- The choice belongs to one placed widget; two widgets can look different.
- Widgets that are already on a home screen keep the light look (default: light).

## Non-goals

- No appearance setting inside the Flutter app.
- No other per-widget settings (which devices appear is still chosen in the app).
- No custom colours.

## Approaches

1. **The platform's own widget settings (chosen).** Android: a configuration
   activity the launcher opens when the widget is added and from the long-press
   menu (`reconfigurable`, Android 12+). iOS: an App Intent configuration, shown
   under long-press → Edit Widget. This is exactly the gesture the user asked for.
2. A setting in the Flutter app, written through `home_widget`. Rejected: it is
   not reachable from the widget, and it cannot easily be per widget.
3. Only follow the device's dark mode, with no setting. Rejected: the user wants
   to choose.

## Design

- **Android.** `WidgetSettingsActivity` (plain dialog-themed activity, three radio
  buttons and a save button) stores `er_theme_<appWidgetId>` = `light | dark |
  system` in the `home_widget` preferences, then re-renders the widgets. The
  Glance widgets read it and provide a `WidgetPalette` through a composition
  local; "system" uses Glance day/night colours. The boiler's ring track is a
  white bitmap tinted with the palette, and its live countdown uses one of three
  layouts (light, dark, resource-qualified). The key is removed when the widget
  is deleted.
- **iOS.** The three widgets move from `StaticConfiguration` to
  `AppIntentConfiguration` with one shared `WidgetAppearanceIntent`
  (`appearance`, default light). The entry carries the appearance; a view
  modifier resolves it against `colorScheme` and injects a `WidgetTheme` through
  the environment.
- **Dark colours.** Background `#14161A`, cards `#23262D`, muted `#32363F`, text
  `#F4F5F7`, secondary text `#9CA3AF`; the orange and blue accents are unchanged.

## Limits

- Android below 12 has no long-press settings entry; there the screen appears
  only when the widget is added. The entry's look depends on the launcher.
- Android below 12 in "follow the device": the colours change at the widget's
  next refresh, not at the moment the phone switches.
