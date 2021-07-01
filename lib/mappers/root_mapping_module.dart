import 'package:automap/automap.dart';
import 'mapping_module.dart';
import 'mqtt_settings_mapping_module.dart';

class RootMappingModule extends MappingModule {
  final List<MappingModule> _mappingModules = [
    MqttSettingsMappingModule()
  ];

  @override
  void registerMappings(AutoMapper mapper) {
    for(var module in _mappingModules) {
      module.registerMappings(mapper);
    }
  }

}