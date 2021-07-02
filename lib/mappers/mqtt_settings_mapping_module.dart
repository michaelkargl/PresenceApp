
import 'package:automap/automap.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/mappers/mapping_module.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';

class MqttSettingsMappingModule extends MappingModule {
  
  @override
  void registerMappings(AutoMapper mapper) {

    mapper.addManualMap(
      (MqttSettings settings, AutoMapper mapper, Map<dynamic, dynamic> params) => MqttSettingsVm(
        brokerHost: settings.brokerHost,
        brokerPort: settings.brokerPort,
        brokerUsername: settings.brokerUsername,
        brokerPassword: settings.brokerPassword,
        commandTopic: settings.commandTopic
      )
    );
  }
}
