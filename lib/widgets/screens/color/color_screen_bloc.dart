

import 'dart:async';

import 'dart:ui';

import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/color/color_publisher.dart';
import 'package:hello_mqtt/disposable.i.dart';

abstract class IColorScreenBloc {
  Sink<Color> get colorSink;
  Stream<Color> get colorStream;
}

class ColorScreenBloc implements IColorScreenBloc, IDisposable {
  final IColorPublisher _publisher;
  final _colorStreamController = StreamController<Color>.broadcast();
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  ColorScreenBloc(this._publisher) {
      _subscriptions.add(
        colorStream.listen((color) async => await _publisher.publish(color))
      );
  }

  ColorScreenBloc.fromContainer(): this(
    // TODO #47: Remove hard coded URL
    GetIt.instance.get<HttpColorPublisher>(param1: Uri.parse("http://192.168.8.119/led"))
  );

  @override
  Sink<Color> get colorSink => _colorStreamController.sink;

  @override
  Stream<Color> get colorStream => _colorStreamController.stream.asBroadcastStream();

  @override
  void dispose() {
    for (var s in _subscriptions) {
      s.cancel();
    }

    _colorStreamController.close();
    _subscriptions.clear();
  }

}