
class MqttSettingsVm {
  final String? brokerHost;
  final int? brokerPort;
  final String? commandTopic;
  final String? brokerUsername;
  final String? brokerPassword;
  final String? cubeHttpAddress;

  MqttSettingsVm({
    this.brokerHost,
    this.brokerPort,
    this.commandTopic,
    this.brokerUsername,
    this.brokerPassword,
    this.cubeHttpAddress
  });
}