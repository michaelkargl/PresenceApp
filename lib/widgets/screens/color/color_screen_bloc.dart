

import 'dart:async';

import 'dart:ui';

import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/color/color_publisher.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:rxdart/rxdart.dart';

abstract class IColorScreenBloc {
  Sink<Color> get colorSink;
  Stream<Color> get colorStream;
}

class ColorScreenBloc implements IColorScreenBloc, IDisposable {
  final IColorPublisher _publisher;
  final _colorStreamController = StreamController<Color>.broadcast();

  ColorScreenBloc(this._publisher) {
      colorStream.listen((color) async => 
        await _publisher.publish(color)
      );
  }

  ColorScreenBloc.fromContainer(): this(
    GetIt.instance.get<HttpColorPublisher>(param1: Uri.parse("http://192.168.8.119/led"))
  );

  @override
  Sink<Color> get colorSink => _colorStreamController.sink;

  @override
  Stream<Color> get colorStream => _colorStreamController.stream.asBroadcastStream();

  @override
  void dispose() {
    _colorStreamController.close();
  }

}