import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/widgets/display/display_painter.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';

class DisplayCanvas extends StatelessWidget implements IDisposable {
  final IPainter _painter = DisplayPainter();
  final IDisplayCanvasBloc _displayCanvasBloc;
  final List<StreamSubscription> _subscriptions = [];

  DisplayCanvas(this._displayCanvasBloc) {
    final elementsSubscription = _displayCanvasBloc.elements$
    .distinct()
    .listen((element) { 
      developer.log("Element received: $element");
      _painter.queueCanvasElement(element);
    });

    _subscriptions.add(elementsSubscription);
  }

  String get className => runtimeType.toString();

  @override
  Widget build(BuildContext context) => GestureDetector(
      onTapDown: (details) {
        developer.log('Tapped local: ${details.localPosition}', name: className);
        developer.log('Tapped global: ${details.globalPosition}', name: className);
        _displayCanvasBloc.tapDownDetailsSink.add(details);
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final canvasSize = Size(constraints.maxWidth, constraints.maxHeight);
          _displayCanvasBloc.canvasSize.add(canvasSize);
          
          return Container(
            width: canvasSize.width,
            height: canvasSize.height,
            child: CustomPaint(painter: _painter as DisplayPainter));
        }
      )
    );

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
  }
}