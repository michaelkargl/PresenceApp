
// TODO: Rename to MqttSettingsVm
class AppSettingsVm {
  final String? brokerHost;
  final int? brokerPort;
  final String? commandTopic;
  final String? brokerUsername;
  final String? brokerPassword;

  AppSettingsVm({
    this.brokerHost,
    this.brokerPort,
    this.commandTopic,
    this.brokerUsername,
    this.brokerPassword
  });
}