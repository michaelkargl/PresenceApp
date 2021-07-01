
// TODO: Rename to MqttSettingsVm
class MqttSettingsVm {
  final String? brokerHost;
  final int? brokerPort;
  final String? commandTopic;
  final String? brokerUsername;
  final String? brokerPassword;

  MqttSettingsVm({
    this.brokerHost,
    this.brokerPort,
    this.commandTopic,
    this.brokerUsername,
    this.brokerPassword
  });
}