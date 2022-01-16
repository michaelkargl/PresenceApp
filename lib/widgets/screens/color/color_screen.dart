

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/widgets/color_picker.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen_bloc.dart';

class ColorScreen extends StatelessWidget {
  final IColorScreenBloc _colorScreenBloc;

  ColorScreen(this._colorScreenBloc);
  ColorScreen.fromContainer() 
    : _colorScreenBloc = GetIt.instance.get<ColorScreenBloc>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ColorPicker(
        onColorSelected: _colorScreenBloc.colorSink.add
      )
    );
  }

}