# ECU TUNER PRO

Starter Flutter project for an iOS motorcycle ECU companion app.

## Current prototype
- Dark dashboard UI
- Connection status placeholder
- Live-data fields intentionally blank until real hardware/protocol is verified
- ECU map, file manager, and settings screens

## Create the Flutter project
1. Install Flutter SDK on Windows and run `flutter doctor`.
2. In this folder run `flutter pub get`.
3. Run `flutter run` on a supported device/emulator.

## Important before real ECU connection
Do not connect or write to an ECU until the exact adapter model, electrical interface,
ECU protocol, pinout, and safe read/write procedure are confirmed. iOS does not support
every generic USB-to-serial adapter; accessory compatibility must be verified.

## App Store
- Display name: ECU TUNER PRO
- Suggested bundle identifier: com.ecutunerpro.app (check availability and replace if needed)
- iOS signing and App Store submission require Apple Developer Program membership.
- Codemagic can build/sign/distribute iOS apps after signing credentials are configured.
