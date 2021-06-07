  import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';

abstract class IDisplayCanvasBloc implements ChangeNotifier, IDisposable {
  Stream<List<ICanvasElement>> get elements$;
  Sink<List<ICanvasElement>> get elementsSink;

  Stream<TapDownDetails> get tapDownDetails$;
  Sink<TapDownDetails> get tapDownDetailsSink;

  Sink<Size> get canvasSize;
  Stream<Size> get canvasSize$;
}


class DisplayCanvasBloc with ChangeNotifier implements IDisplayCanvasBloc {
  final StreamController<List<ICanvasElement>> _elementsController = StreamController.broadcast(); // ignore: close_sinks
  final StreamController<TapDownDetails> _tapDownDetailsController = StreamController.broadcast();  // ignore: close_sinks
  final StreamController<Size> _canvasSizeController = StreamController.broadcast(); // ignore: close_sinks

  final List<StreamSubscription> _subscriptions = [];
  List<StreamController> get _disposableControllers => [
    _elementsController,
    _tapDownDetailsController,
    _canvasSizeController
  ];

  @override Stream<List<ICanvasElement>> get elements$ => _elementsController.stream;
  @override Sink<List<ICanvasElement>> get elementsSink => _elementsController.sink;
  
  @override Stream<TapDownDetails> get tapDownDetails$ => _tapDownDetailsController.stream;
  @override Sink<TapDownDetails> get tapDownDetailsSink => _tapDownDetailsController.sink;

  @override Sink<Size> get canvasSize => _canvasSizeController.sink;
  @override Stream<Size> get canvasSize$ => _canvasSizeController.stream;

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
    _disposableControllers.forEach((s) {
      s.sink.close();
      s.close();
    });

    super.dispose();
  }
}