import 'package:moor/moor.dart';

@DataClassName("MqttSettings")
class MqttSettingsEntity extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get key => text().nullable().withLength(max: 100)();
  TextColumn get value => text().nullable().withLength(max: 100)();
}