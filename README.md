# easyRemote

A personal, ad-free, open-source smart home controller for **Home Assistant** (Flutter, Android + iOS).
Talks directly to your server over the WebSocket and REST APIs — no cloud, no third-party apps.

## Setup
1. Run the app on the home Wi-Fi. It finds Home Assistant by itself (mDNS `_home-assistant._tcp`,
   falling back to `http://homeassistant.local:8123`); an address can also be typed in.
2. Sign in with your Home Assistant username and password (and the two-factor code, if enabled).
   The password is not stored: the app runs Home Assistant's own login flow, creates a
   long-lived access token named **easyRemote** (Profile → Security lists it, and can revoke it),
   and keeps only that. The remote URL is taken from Home Assistant's external URL, if one is set.
3. Or tap **I already have a token** for a step-by-step guide: it opens Profile → Security on your
   server and pastes the copied token by itself.

The app prefers the local URL and falls back to the remote one.

### Without Home Assistant: Smart Life through Tuya's cloud
On the connect screen, **I don't have Home Assistant** opens a guide: create a free cloud project on
platform.tuya.com (Smart Home, same data center as the Smart Life account), link the Smart Life
account to it by scanning its QR code, and paste the project's Access ID and Access Secret.
The app then polls Tuya's OpenAPI while in the foreground (`lib/core/tuya/`) and presents the devices
as the same entities the rest of the app uses (`lib/features/devices/data/tuya/`). Supported: switches,
sockets, lights, curtains, ACs/thermostats, IR-hub air conditioners, sensors, and a boiler auto-off on
the device's own countdown. Schedules, scenes, history, device import and home widgets need Home Assistant.
Tuya's free IoT Core access is a trial that must be extended every few months (free).

## How it works
- **Live state & commands:** one WebSocket (`lib/core/network/ha_websocket_client.dart`) with auto-reconnect,
  ping keep-alive, and local→remote URL failover.
- **Timers, scenes, boiler auto-off:** saved as Home Assistant automations (ids `easyremote_*`) via the
  config REST API, so they run even when the phone is off. One-time timers clean themselves up.
- **Home widgets:** native Android Glance (`android/app/src/main/kotlin/.../widgets`) and iOS WidgetKit
  (`ios/EasyRemoteWidgets`) call the REST API directly. Contract: `docs/home_widgets_contract.md`.

## Development
```bash
flutter pub get
dart run build_runner build   # freezed, json, hive, slang
flutter test
```

## iOS on a real device
In Xcode → Signing & Capabilities, for both **Runner** and **EasyRemoteWidgets**: choose your team and enable
**App Groups** → `group.com.KHEasyDev.easy_remote`. If you change the bundle id, update the App Group in both
entitlements, in `HomeWidgetStore.appGroupId` and in `ios/EasyRemoteWidgets/Shared.swift`.
