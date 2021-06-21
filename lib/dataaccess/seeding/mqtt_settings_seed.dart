
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/seeding/seed.interface.dart';
import 'package:moor/moor.dart';


abstract class IMqttSettingsSeed extends ISeed<MqttSettingsEntityCompanion> {
}

class MqttSettingsSeed implements IMqttSettingsSeed {
  @override
  String get key => "${runtimeType}_a3438d32-c28b-481c-b610-cbf7df646b77";

  @override
  double get version => 0.1;

  @override
  MqttSettingsEntityCompanion get value => MqttSettingsEntityCompanion(
    id: Value(0),
    brokerHost: Value('seeded_broker'),
    brokerPassword: Value('seeded_password'),
    brokerPort: Value(1234),
    brokerUsername: Value('seeded_user'),
    commandTopic: Value('seeded_topic')
  );
}
