import 'package:moor/moor.dart';

@DataClassName("MqttSettings")
class MqttSettingsEntity extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get key => text().withLength(min: 1, max: 100)();
  TextColumn get value => text().withLength(min: 1, max: 100)();
}