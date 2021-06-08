import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/main_module.dart';
import 'package:provider/provider.dart';
import 'widgets/app.dart';
import 'widgets/screens/display/display_canvas_bloc.dart';

Future<App> configureApplication() async {
  await MainModule().registerComponents();

  EquatableConfig.stringify = true;

  return GetIt.instance.get<App>();
}

void main() async {
  final app = await configureApplication();
  
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => GetIt.instance.get<IDisplayCanvasBloc>())
  ], child: app));
}