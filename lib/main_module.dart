
import 'package:automap/automap.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/data_access_module.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/mappers/auto_map.dart';
import 'package:hello_mqtt/mappers/root_mapping_module.dart';
import 'package:hello_mqtt/mqtt/mqtt_client_cross_picker.dart';
import 'package:hello_mqtt/options/options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/title_options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/version_options.dart';
import 'package:hello_mqtt/settings/app_settings_bloc.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:hello_mqtt/widgets/app.dart';
import 'package:hello_mqtt/widgets/mqtt_input.dart';
import 'package:hello_mqtt/widgets/mqtt_log_viewer/mqtt_log_viewer_bloc.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen_bloc.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen_bloc.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_bloc.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hello_mqtt/options/options_extension.dart';
class MainModule extends IocModule {

  @override
  Future<void> registerInContainer(GetIt rootContainer) async {
    await DataAccessModule().registerComponents();

      // mind the order => Elements below rely on the existance of elements above
      _registerConfiguration(rootContainer);
      _registerMappings(rootContainer);
      _registerMqtt(rootContainer);
      _registerBlocs(rootContainer);
      _registerWidgets(rootContainer);
      _registerScreens(rootContainer);
    }

    _registerMappings(GetIt container) {
      container.registerLazySingleton<AutoMapper>(() => AutoMapper.I);
      container.registerFactory<RootMappingModule>(() => RootMappingModule());

      _regsiterMap<TSource, TDest>() => container.registerFactory<IAutomap<TSource, TDest>>(() => 
        Automap<TSource, TDest>(container.get<AutoMapper>())
      );

      _regsiterMap<MqttSettings, MqttSettingsVm>();
    }
    
      _registerConfiguration(GetIt container) {
        // TODO: Research if there is a way to defer long-running initializations like that
        // TODO: Background initializing? Plymouth screen? Send user to landing page that does the loading?
        container.registerSingletonAsync<SharedPreferences>(() => SharedPreferences.getInstance());
        container.registerOption<VersionOption>(VersionOptionProvider(container.getAsync<SharedPreferences>()));
        container.registerOption<TitleOption>(TitleOptionProvider(container.getAsync<SharedPreferences>()));
      }
    
      _registerScreens(GetIt container) {
        container.registerFactory<AppSettings>(() => AppSettings());
        container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
        container.registerFactory<MqttLogScreen>(() => MqttLogScreen(container.get<MqttLogScreenBloc>()));
        container.registerFactory<DisplayScreen>(() {
          final canvasBloc = container.get<IDisplayCanvasBloc>();
          final unitOfWork = container.get<IUnitOfWork>();
          final mapper = container.get<IAutomap<MqttSettings, MqttSettingsVm>>();
          final displayScreenBloc = DisplayScreenBloc(canvasBloc, unitOfWork, mapper);

          return DisplayScreen(canvasBloc, displayScreenBloc);
        });
      }
    
      _registerWidgets(GetIt container) {
        container.registerLazySingleton(() => App(
          container.get<IOption<TitleOption>>(),
          container.get<IOption<VersionOption>>()
        ));
        container.registerFactory(() => DisplayCanvas(container.get<IDisplayCanvasBloc>()));
        container.registerFactory<MqttInput>(() => MqttInput(
          container.get<IUnitOfWork>(), 
          container.get<AppSettingsBloc>()
        ));
      }
    
      _registerBlocs(GetIt container) {
        container.registerFactory<AppSettingsBloc>(() => AppSettingsBloc(container.get<IUnitOfWork>()));
        container.registerFactory<IDisplayCanvasBloc>(() => DisplayCanvasBloc());
        container.registerFactory<IToolSelectorBloc>(() => ToolSelectorBloc());
        container.registerFactory<MqttLogScreenBloc>(() => MqttLogScreenBloc(
          container.get<IUnitOfWork>(),
          container.get<IAutomap<MqttSettings, MqttSettingsVm>>()
        ));
        container.registerFactory<MqttLogViewerBloc>(() => MqttLogViewerBloc(container.get<MqttClient>()));
      }
    
      _registerMqtt(GetIt container) {
        container.registerFactory<MqttClient>(() => MqttClientCrossPicker().pick());
      }  
}