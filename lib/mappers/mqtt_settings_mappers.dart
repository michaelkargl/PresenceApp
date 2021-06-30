
import 'package:automap/automap.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';

abstract class MappingModule {
  void registerMappings(AutoMapper mapper);
}


class MqttSettingsMappings extends MappingModule {
  
  @override
  void registerMappings(AutoMapper mapper) {

    mapper.addManualMap((MqttSettings settings, AutoMapper mapper, Map<dynamic, dynamic> params) => 
      AppSettingsVm(
        brokerHost: settings.brokerHost,
        brokerPort: settings.brokerPort,
        brokerUsername: settings.brokerUsername,
        brokerPassword: settings.brokerPassword,
        commandTopic: settings.commandTopic
      )
    );
  }
}

class RootMappingModule extends MappingModule {
  final List<MappingModule> _mappingModules = [
    MqttSettingsMappings()
  ];

  @override
  void registerMappings(AutoMapper mapper) {
    for(var module in _mappingModules) {
      module.registerMappings(mapper);
    }
  }

}