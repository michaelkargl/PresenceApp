

import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/color_picker.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen_bloc.dart';

class ColorScreen extends StatelessWidget {
  final IColorScreenBloc _colorScreenBloc;

  ColorScreen(this._colorScreenBloc);
  ColorScreen.fromContainer() : this(
    ColorScreenBloc.fromContainer()
  );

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