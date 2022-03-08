
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/seeding/seed.interface.dart';
import 'package:moor/moor.dart';


abstract class IMqttSettingsSeed extends ISeed<MqttSettingsEntityCompanion> {
}

class MqttSettingsSeed implements IMqttSettingsSeed {
  @override
  String get key => "${runtimeType}_a3438d32-c28b-481c-b610-cbf7df646b77";

  @override
  double get version => 0.1;

  // One can use a public broker for testing
  // Use https://test.mosquitto.org/ as broker
  //     Broker: ws://test.mosquitto.org
  //     Path: /mqtt
  //     Port: 8080
  // and use the emqx dashboard to monitor the traffic
  // https://www.emqx.io/mqtt/public-mqtt5-broker


  @override
  MqttSettingsEntityCompanion get value => MqttSettingsEntityCompanion(
    id: Value(0),
    brokerHost: Value('ws://test.mosquitto.org'),
    brokerPort: Value(8080),
    brokerUsername: Value.absent(),
    brokerPassword: Value.absent(),
    commandTopic: Value('zube-mobile'),
    cubeHttpAddress: Value('http://127.0.0.1')
  );
}
