# Zube Mobile

An app for controlling the Zube Cube (😂 that name always cracks me up)

Basic features:

- Provide the means to control aspects of the cube
  - Paint onto the screen
  - Switch cube into a different mode
- Act as a digital-twin that reflects the current state of the cube
  - Displays the contents of the screen
  - Displays sensor outputs as they are now
- Please refer to the milestone list for more a more up-to-date view of features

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

## Project Setup

For a linux environment, the setup steps are pretty simple
```bash
# Install flutter SDK
sudo snap install flutter --classic
# Check to see whats missing
flutter doctor
# Install chrome or chromium
sudo apt-get install chromium-browser
# Chromium isn't autodetected
CHROME_EXECUTABLE="$(which chromium)" flutter doctor
```

## Starting

This project uses a mobile-first web-app approach and can therefore be run without android / ios emulator. The application will support mobile platforms as well.

1. Fetch all external package dependencies
   `flutter pub get`
1. [Generate repository classes](https://moor.simonbinder.eu/docs/getting-started/#generating-the-code) \
   `flutter packages pub run build_runner build`
1. Run the app
   - List all available flutter devices\
     `flutter devices`
   - Run the application under the device of your choice. On windows\
     `flutter run -d edge`
     `flutter run -d web-server`

### Known analytics

By default, after install, Dart enables google analytics which can be disabled with

```powershell
dart --disable-analytics
```

## Definition of Done

To keep our work consistent, please refer to README's sister file:

- [DEFINITION_OF_DONE.md](./DEFINITION_OF_DONE.md)
