import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';

import '../../display/canvas_rectangle.dart';
import '../../display/text_element.dart';

abstract class IDisplayScreenBloc {
}

class DisplayScreenBloc implements IDisplayScreenBloc {
  final IDisplayCanvasBloc _displayCanvasBloc;

  DisplayScreenBloc(this._displayCanvasBloc) {
    // TODO: dispose of susbcription
    _displayCanvasBloc.tapDownDetails$
    .distinct()
    .listen(_drawAtPosition);
  }

  void _drawAtPosition(TapDownDetails details) {
    final rectangle = CanvasRectangle(Colors.black, details.localPosition, Size.square(50));
    final text = CanvasText("🍄", details.localPosition, color: Colors.white, textScale: 3);

    _displayCanvasBloc.elementsSink.add(rectangle);
    _displayCanvasBloc.elementsSink.add(text);
  }
}