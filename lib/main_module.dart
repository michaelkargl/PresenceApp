
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/settings/app_settings_bloc.dart';
import 'package:hello_mqtt/widgets/app.dart';
import 'package:hello_mqtt/widgets/mqtt_input.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen_bloc.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_bloc.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainModule {

  Future<void> registerComponents() async {
    var container = GetIt.instance;

    await _registerDatabaseServicesAsync(container);
    _registerBlocs(container);
    _registerWidgets(container);
    _registerScreens(container);
    _registerConfiguration(container);
  }

  _registerConfiguration(GetIt container) {
    container.registerFactoryAsync<SharedPreferences>(() => SharedPreferences.getInstance());
  }

  _registerScreens(GetIt container) {
    container.registerFactory<AppSettings>(() => AppSettings());
    container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
    container.registerFactory<DisplayScreen>(() {
      final canvasBloc = GetIt.instance.get<IDisplayCanvasBloc>();
      final displayScreenBloc = DisplayScreenBloc(canvasBloc);
      return DisplayScreen(canvasBloc, displayScreenBloc);
    });
  }

  _registerWidgets(GetIt container) {
    container.registerLazySingleton(() => App.fromContainer(container));
    container.registerFactory(() => DisplayCanvas(container.get<IDisplayCanvasBloc>()));
    container.registerFactory<MqttInput>(() => MqttInput(
      container.get<IUnitOfWork>(), 
      container.get<AppSettingsBloc>()
    ));
  }

  _registerBlocs(GetIt container) {
    container.registerFactory<AppSettingsBloc>(() => new AppSettingsBloc(container.get<IUnitOfWork>()));
    container.registerFactory<IDisplayCanvasBloc>(() => DisplayCanvasBloc());
    container.registerFactory<IToolSelectorBloc>(() => ToolSelectorBloc());
  }

  Future<void> _registerDatabaseServicesAsync(GetIt container) async {
    var appDb = await openConnectionWeb('db.sqlite');
    container.registerSingleton<ApplicationDb>(appDb);
    container.registerFactory<IUnitOfWork>(() => new UnitOfWork(container.get<ApplicationDb>()));
  }
}