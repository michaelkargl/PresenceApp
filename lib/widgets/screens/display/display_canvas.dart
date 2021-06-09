import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/widgets/display/display_painter.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';

class DisplayCanvas extends StatelessWidget implements IDisposable {
  final IPainter _painter = DisplayPainter();
  final IDisplayCanvasBloc _displayCanvasBloc;
  final List<StreamSubscription> _subscriptions = [];

  DisplayCanvas(this._displayCanvasBloc) {
    final elementsSubscription = _displayCanvasBloc.elements$
    .distinct()
    .listen((elements) {
      developer.log("Element received: $elements");
      _painter.queueCanvasElements(elements);
    });

    _subscriptions.add(elementsSubscription);
  }

  _handleDisplayTapDownGesture(TapDownDetails details) {
    developer.log('Tapped local: ${details.localPosition}', name: "$runtimeType");
    developer.log('Tapped global: ${details.globalPosition}', name: "$runtimeType");
    _displayCanvasBloc.tapDownDetailsSink.add(details);
  }

  // Enables us to retrieve the actual viewport we can use to programmatically render shapes
  _updateCanvasSize(double width, double height) => 
    _displayCanvasBloc.canvasSize.add(Size(width, height));

  Widget _buildDisplayCanvas(BuildContext context, BoxConstraints constraints) => Container(
    width: constraints.maxWidth,
    height: constraints.maxHeight,
    child: CustomPaint(painter: _painter as DisplayPainter)
  );

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: _handleDisplayTapDownGesture,
    child: LayoutBuilder(
      builder: (context, constraints) {
        _updateCanvasSize(constraints.maxWidth, constraints.maxHeight);
        return _buildDisplayCanvas(context, constraints);
      }
    )
  );

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
  }
}