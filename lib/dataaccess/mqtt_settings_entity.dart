import 'package:moor/moor.dart';


@DataClassName("MqttSettings")
class MqttSettingsEntity extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get brokerHost => text().nullable().withLength(max: 65536)(); // Assuming ASCII
  IntColumn get brokerPort => integer()();
  // Mqtt spec specifies text to be encoded in UTF8. 1 char = 1-4 bytes
  TextColumn get commandTopic => text().nullable().withLength(max: 16384)();
  TextColumn get brokerUsername => text().nullable().withLength(max: 16384)();
  TextColumn get brokerPassword => text().nullable().withLength(max: 16384)();

  TextColumn get cubeHttpAddress => text().nullable().withLength(max: 65536)();
}