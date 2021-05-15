import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';
import 'package:hello_mqtt/widgets/display/canvas_rectangle.dart';
import 'package:hello_mqtt/widgets/display/display_painter.dart';
import 'package:hello_mqtt/widgets/display/text_element.dart';


class DisplayCanvas extends StatelessWidget {
  late final IPainter _painter;

  DisplayCanvas() : this.withElements([]);
  DisplayCanvas.withElements(List<ICanvasElement> elements) {
    _painter = DisplayPainter.withElements(elements);
  }

  @override
  Widget build(BuildContext context) =>GestureDetector(
      onTapDown: (details) {
        developer.log('Tapped local: ${details.localPosition}', name: 'DisplayScreen.build');
        developer.log('Tapped global: ${details.globalPosition}', name: 'DisplayScreen.build');
        _painter.queueCanvasElement(CanvasRectangle(Colors.black, details.localPosition, Size.square(50)));
        _painter.queueCanvasElement(CanvasText("🍄", details.localPosition, color: Colors.white, textScale: 3));
      },
      child: LayoutBuilder(
        builder: (context, constraints) => Container(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: CustomPaint(painter: _painter as DisplayPainter),
        )
      )
    );

}