import 'dart:ui';

import 'canvas_element.dart';

class CanvasRectangle implements ICanvasElement {
  final Color _color;
  final Offset _position;
  final Size _size;

  CanvasRectangle(this._color, this._position, this._size);

  @override Offset get position => _position;
  @override Color get color => _color;
  @override 
  void paint(Canvas canvas, Paint paint) {
    final rectangle = Rect.fromPoints(
      _size.topLeft(position),
      _size.bottomRight(position)
    );

    canvas.drawRect(
      rectangle, 
      paint..color = color
    );
  }
}