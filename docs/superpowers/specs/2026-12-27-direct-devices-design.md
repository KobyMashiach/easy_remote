# Direct devices: Tami4 water bar and LG webOS TV

## Why
The user's Tami4 Edge bar and LG TV are not in Smart Life, so the app cannot show or
control them. They should be added by type and used like any other device.

## Goals
- "Add device": Water bar -> Tami4; TV -> LG (webOS). Reachable from the home screen's add
  button and from settings, also when the app is connected through Smart Life.
- Added devices appear in the device list and can be placed on the dashboard.
- Water bar screen: boil, prepare a saved drink, filter and UV status.
- TV screen, a full remote: power, volume, mute, channels, arrows / OK / back / home / menu,
  play controls, number and colour keys, inputs, apps.
- The Android quick buttons use the devices added here; the TV's MAC is read from the TV.

## Non-goals
- Home Assistant is not used for these devices in any way.
- No timers or scenes for them (those run in Smart Life's cloud).
- No other TV or water bar brands yet.

## Constraints
- The TV is reachable only from the home Wi-Fi. Pairing is approved once on the TV screen.
  Turning on is Wake-on-LAN and needs "Turn on via Wi-Fi" enabled on the TV.
- Strauss sign-in needs an SMS code and a reCAPTCHA token. The app never bypasses the
  reCAPTCHA. If Strauss' own sign-in page can run inside the app, use it; otherwise the
  user pastes a refresh token.
- The Tami4 refresh token rotates and is shared with the native widget: one stored copy.
- The Tami4 API is unofficial.

## Approaches
1. **Direct from the phone (chosen).** Works with Smart Life alone, no server at home.
2. Through Home Assistant: ready-made integrations, but needs a server. Rejected by the user.
3. Home-screen widgets only (what exists today): no devices inside the app.

## Decided by the user
Direct connection without Home Assistant; full TV remote; the type -> brand add flow.

## Builder's calls
- Entities `media_player.lg_<id>` and `water_bar.tami4_<id>` are merged into the device list
  next to the active backend's, so existing screens pick them up.
- Commands for these ids are routed to their own data source, never to the backend.
