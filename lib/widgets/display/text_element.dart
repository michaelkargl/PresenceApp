import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';

class CanvasText implements ICanvasElement {
  final Color? color;
  final Offset _position;
  final String _text;
  final double textScale;

  CanvasText(this._text, this._position, { this.color, this.textScale = 1 });

  @override Offset get position => _position;
  
  @override
  void paint(Canvas canvas, Paint paint) {
    TextSpan span = new TextSpan(style: new TextStyle(color: color), text: _text);
    TextPainter tp = new TextPainter(
      text: span, 
      textAlign: TextAlign.left, 
      textDirection: TextDirection.ltr,
      textScaleFactor: textScale);
    
    tp.layout();
    tp.paint(canvas, _position);
  }
}