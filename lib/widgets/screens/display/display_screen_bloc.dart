import 'dart:developer' as developer;
import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../display/canvas_rectangle.dart';
import '../../display/text_element.dart';

abstract class IDisplayScreenBloc {
  Sink<void> get drawBackgroundSink;
}

class DisplayScreenBloc implements IDisplayScreenBloc {
  final IDisplayCanvasBloc _displayCanvasBloc;
  final StreamController<void> _drawBackgroundController = StreamController();

  DisplayScreenBloc(this._displayCanvasBloc) {
    // TODO: dispose of susbcriptions and controllers
    _displayCanvasBloc.tapDownDetails$
    .distinct()
    .listen(_drawAtPosition);

    ZipStream.zip2(
      _displayCanvasBloc.canvasSize$, 
      _drawBackground$, 
      (Size size, _) => size
    ).listen((size) {
      developer.log("Drawing background with size: $size", name: className);
      _queueBackdrop(1000, size);
    });
    
  }

  String get className => runtimeType.toString();

  Sink<void> get drawBackgroundSink => _drawBackgroundController.sink;
  Stream get _drawBackground$ => _drawBackgroundController.stream;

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

  void _queueRandomSquare(Size screenSize) {
    final rectangle = _createRandomRectangle(screenSize);
    _queueCanvasElement(rectangle);
  }

  void _queueBackdrop(int count, Size screenSize) {
    List.generate(count, (index) => index).forEach((_) =>
      _queueRandomSquare(screenSize)
    );
  }

  void _drawAtPosition(TapDownDetails details) {
    final rectangle = CanvasRectangle(Colors.black, details.localPosition, Size.square(50));
    final text = CanvasText("🍄", details.localPosition, color: Colors.white, textScale: 3);

    _displayCanvasBloc.elementsSink.add(rectangle);
    _displayCanvasBloc.elementsSink.add(text);
  }
}