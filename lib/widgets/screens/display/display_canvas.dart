import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';
import 'package:hello_mqtt/widgets/display/display_painter.dart';


abstract class IDisplayCanvasBloc implements ChangeNotifier, IDisposable {
  Stream<ICanvasElement> get elements$;
  Sink<ICanvasElement> get elementsSink;

  Stream<TapDownDetails> get tapDownDetails$;
  Sink<TapDownDetails> get tapDownDetailsSink;
}

class DisplayCanvasBloc with ChangeNotifier implements IDisplayCanvasBloc {
  final StreamController<ICanvasElement> _elementsController = StreamController.broadcast(); // ignore: close_sinks
  final StreamController<TapDownDetails> _tapDownDetailsController = StreamController.broadcast();  // ignore: close_sinks

  final List<StreamSubscription> _subscriptions = [];
  List<StreamController> get _disposableControllers => [
    _elementsController,
    _tapDownDetailsController
  ];

  @override Stream<ICanvasElement> get elements$ => _elementsController.stream;
  @override Sink<ICanvasElement> get elementsSink => _elementsController.sink;
  
  @override Stream<TapDownDetails> get tapDownDetails$ => _tapDownDetailsController.stream;
  @override Sink<TapDownDetails> get tapDownDetailsSink => _tapDownDetailsController.sink;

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

class DisplayCanvas extends StatelessWidget implements IDisposable {
  final IPainter _painter = DisplayPainter();
  final IDisplayCanvasBloc _displayCanvasBloc;
  final List<StreamSubscription> _subscriptions = [];

  DisplayCanvas(this._displayCanvasBloc) {
    final elementsSubscription = _displayCanvasBloc.elements$.listen((element) { 
      print("Element received: $element");
      _painter.queueCanvasElement(element);
    });

    _subscriptions.add(elementsSubscription);
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
      onTapDown: (details) {
        developer.log('Tapped local: ${details.localPosition}', name: 'DisplayScreen.build');
        developer.log('Tapped global: ${details.globalPosition}', name: 'DisplayScreen.build');
        _displayCanvasBloc.tapDownDetailsSink.add(details);
      },
      child: LayoutBuilder(
        builder: (context, constraints) => Container(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: CustomPaint(painter: _painter as DisplayPainter),
        )
      )
    );

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
  }
}