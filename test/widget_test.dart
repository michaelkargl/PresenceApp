// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_mqtt/options/options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/title_options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/version_options.dart';
import 'package:hello_mqtt/widgets/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late final IOption<TitleOption> _titleOption;
  late final IOption<VersionOption> _versionOption;

  _givenSettingsAsync(Map<String, Object> values) {
    SharedPreferences.setMockInitialValues(values);
    final _preferences = SharedPreferences.getInstance();
    _titleOption = TitleOptionProvider(_preferences);
    _versionOption = VersionOptionProvider(_preferences);
  }
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    _givenSettingsAsync({ 'appVersion': '1.0' });
    
    final appWidget = App(_titleOption, _versionOption);
    await tester.pumpWidget(appWidget);

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
