import 'dart:developer' as developer;
import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../display/canvas_rectangle.dart';
import '../../display/text_element.dart';

abstract class IDisplayScreenBloc {
  Sink<void> get drawBackgroundSink;
}

class DisplayScreenBloc implements IDisplayScreenBloc, IDisposable {
  final List<StreamSubscription> _subscriptions = [];
  final IDisplayCanvasBloc _displayCanvasBloc;
  final StreamController<void> _drawBackgroundController = StreamController(); // ignore: close_sinks

  DisplayScreenBloc(this._displayCanvasBloc) {
    final tapDownSubscription = _displayCanvasBloc.tapDownDetails$
    .distinct()
    .listen(_drawAtPosition);

    final backdropSubscription = ZipStream.zip2(
      _displayCanvasBloc.canvasSize$, 
      _drawBackground$, 
      (Size size, _) => size
    ).listen((size) {
      developer.log("Drawing background with size: $size", name: className);
      _queueBackdrop(1000, size);
    });

    _subscriptions.add(tapDownSubscription);
    _subscriptions.add(backdropSubscription);
  }

  String get className => runtimeType.toString();

  Sink<void> get drawBackgroundSink => _drawBackgroundController.sink;
  Stream get _drawBackground$ => _drawBackgroundController.stream;

  List<StreamController> get _disposableControllers => [
    _drawBackgroundController
  ];

  Color _getRandomColor() {
    int randomRGBValue() => Random().nextInt(255);
    double randomOpacity() => Random().nextDouble();

    return Color.fromRGBO(
      randomRGBValue(),
      randomRGBValue(),
      randomRGBValue(),
      randomOpacity()
    );
  }

  CanvasRectangle _createRandomRectangle(Size screenSize) {
    final x = Random().nextInt(screenSize.width.truncate());
    final y = Random().nextInt(screenSize.height.truncate());
    final a = Random().nextInt((screenSize.shortestSide / 5).truncate());
    final color = _getRandomColor();
    
    return CanvasRectangle(
      color, 
      Offset(x.toDouble(), y.toDouble()),
      Size.square(a.toDouble())
    );
  }

  void _queueCanvasElement(ICanvasElement element) => _displayCanvasBloc.elementsSink.add(
    element
  );

  void _queueBackdrop(int count, Size screenSize) {
    final elements = List
        .generate(count, (index) => index)
        .map((_) => _createRandomRectangle(screenSize));
    
    elements.forEach(_queueCanvasElement);
  }

  void _drawAtPosition(TapDownDetails details) {
    final rectangle = CanvasRectangle(Colors.black, details.localPosition, Size.square(50));
    final text = CanvasText("🍄", details.localPosition, color: Colors.white, textScale: 3);

    _displayCanvasBloc.elementsSink.add(rectangle);
    _displayCanvasBloc.elementsSink.add(text);
  }

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
    _disposableControllers.forEach((c) { 
      c.sink.close();
      c.close();
    });

    _disposableControllers.clear();
    _subscriptions.clear();
  }
}