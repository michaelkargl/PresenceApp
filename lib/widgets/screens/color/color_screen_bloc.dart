

import 'dart:async';

import 'dart:ui';

import 'package:hello_mqtt/disposable.i.dart';

abstract class IColorScreenBloc {
  Sink<Color> get colorSink;
}

class ColorScreenBloc implements IColorScreenBloc, IDisposable {
  final _colorStreamController = StreamController<Color>.broadcast();

  @override
  Sink<Color> get colorSink => _colorStreamController.sink;

  @override
  void dispose() {
    _colorStreamController.close();
  }

}