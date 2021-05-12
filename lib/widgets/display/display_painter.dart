import 'dart:developer' as developer;
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DisplayPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {
    developer.log('Painting onto canvas with size: $size', name: 'DisplayPainter.paint');

    var paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2.0
      ..color = Color.fromRGBO(128, 0, 128, 100)
      ..isAntiAlias = true;

      for(int i = 1000; i >= 0; i--) {
        paint.color = _getRandomColor();
        _drawRandomSquare(canvas, size, paint);
      }

      canvas.save();
      canvas.restore();
    }
  
    @override
    bool shouldRepaint(covariant CustomPainter oldDelegate) => false;

    Color _getRandomColor() {
      int randomRGBValue() => Random().nextInt(255);
      return Color.fromRGBO(
        randomRGBValue(),
        randomRGBValue(),
        randomRGBValue(),
        0.95
      );
    }

    void _drawRandomSquare(Canvas canvas, Size size, Paint paint) {
      final x = Random().nextInt(size.width.truncate());
      final y = Random().nextInt(size.height.truncate());
      final a = Random().nextInt((size.shortestSide / 5).truncate());
            
      _drawSquare(
        canvas: canvas, 
        position: Offset(x.toDouble(), y.toDouble()),
        size: Size.square(a.toDouble()),
        paint: paint
      );
    }

    void _drawSquare({
      required Canvas canvas, 
      required Offset position, 
      required Size size, 
      required Paint paint
    }) {
      final rect = Rect.fromPoints(
        size.topLeft(position),
        size.bottomRight(position)
      );
      
      canvas.drawRect(rect, paint);
    }
}