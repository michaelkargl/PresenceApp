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

![GIF showing the app pushing color information to MQTT broker](./images/mqtt-app-demo.gif)

## Getting Started

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://flutter.dev/docs/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://flutter.dev/docs/cookbook)

For help getting started with Flutter, view our
[online documentation](https://flutter.dev/docs), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Project Setup

The simplest way to install flutter is to extract it manually. Download the latest supported stable flutter 
version (see [pubspec.yaml])
* <https://docs.flutter.dev/get-started/install/linux/web?tab=download#install-the-flutter-sdk>

```bash
# 1. Download and extract the tar.xz
sudo su
mkdir /opt/sdks/flutter && cd /opt/sdks/flutter
tar --extract --file=/tmp/Downloads/flutter_linux_2.10.5-stable.tar.xz --verbose

# Allows for version switching in the future
cd /usr/bin 
ln --symbolic /opt/sdks/flutter/flutter_linux_2.10.5-stable flutter

# Extend $PATH variable with flutter sdk path
export FLUTTER_SDK_ROOT='/usr/bin/flutter'
export PATH="$PATH:$FLUTTER_SDK_ROOT"
```

```bash
# Check to see whats missing
flutter doctor
# Install chromium for maximum debugging support
sudo apt-get install chromium-browser
# Chromium isn't auto-detected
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
   - Run the application under the device of your choice
     `flutter config --enable-web`
     `flutter run -d edge`
     `flutter run -d web-server`

## Deployment

To spare CI minutes, only `stable` versions are deployed.

- Merge the latest changes to the `stable` branch

### Known analytics

By default, after install, Dart enables google analytics which can be disabled with

```powershell
dart --disable-analytics
```

## Definition of Done

To keep our work consistent, please refer to README's sister file:

- [DEFINITION_OF_DONE.md](./DEFINITION_OF_DONE.md)
