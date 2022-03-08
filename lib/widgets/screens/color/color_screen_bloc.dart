import 'dart:async';
import 'dart:ui';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/services/zube_led_control_service.dart';

abstract class IColorScreenBloc {
  Sink<Color> get colorSink;
  Stream<Color> get colorStream;
}

class ColorScreenBloc implements IColorScreenBloc, IDisposable {
  final _colorStreamController = StreamController<Color>.broadcast();
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  ColorScreenBloc(ZubeLedControlService ledControlService) {
    _subscriptions.add(
      colorStream.listen((color) async {
        await ledControlService.setLedColor(0, color);
        await ledControlService.setLedColor(1, color);
      })
    );
  }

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