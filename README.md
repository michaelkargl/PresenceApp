# hello_mqtt

A playground for flutter messaging over mqtt

## Current State

![GIF showing the app pushing color information to MQTT broker](./images/mqtt-app-demo.gif)

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://flutter.dev/docs/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://flutter.dev/docs/cookbook)

For help getting started with Flutter, view our
[online documentation](https://flutter.dev/docs), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Starting

This project uses a mobile-first approach and can therefore be run without android / ios emulator.

1. Fetch all external package dependencies
   `flutter pub get`
1. [Generate repository classes](https://moor.simonbinder.eu/docs/getting-started/#generating-the-code) \
   `flutter packages pub run build_runner build`
1. Run the app
   * List all available flutter devices\
    `flutter devices`
   * Run the application under the device of your choice. On windows\
     `flutter run -d edge`

### Known analytics

By default, after install, Dart enables google analytics which can be disabled with
```powershell
dart --disable-analytics
```