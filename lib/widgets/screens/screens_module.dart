import 'dart:html';

import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/mappers/auto_map.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen_bloc.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen_bloc.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';

class ScreensModule extends IocModule {
  @override
  Future<void> registerInContainer(GetIt container) {
        container.registerFactory<AppSettings>(() => AppSettings());
        container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
        container.registerFactory<MqttLogScreen>(() => MqttLogScreen(container.get<MqttLogScreenBloc>()));
        container.registerFactory(() => ColorScreen(container.get<IColorScreenBloc>()));
        container.registerFactory<DisplayScreen>(() {
          final canvasBloc = container.get<IDisplayCanvasBloc>();
          final unitOfWork = container.get<IUnitOfWork>();
          final mapper = container.get<IAutomap<MqttSettings, MqttSettingsVm>>();
          final displayScreenBloc = DisplayScreenBloc(canvasBloc, unitOfWork, mapper);

          return DisplayScreen(canvasBloc, displayScreenBloc);
        });

        return Future.value();
  }

}