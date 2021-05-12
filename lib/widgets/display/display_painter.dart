import 'dart:developer' as developer;
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class IDisplayPainter {
  void queueSquare({
      required Offset position, 
      required Size size, 
      bool notifyListeners
  });
}
class DisplayPainter extends CustomPainter with ChangeNotifier implements IDisplayPainter{
  final List<Rect> _rectangles = [];
  bool _backdropDrawn = false;

  @override
  void paint(Canvas canvas, Size size) {
    developer.log('Painting onto canvas with size: $size', name: 'DisplayPainter.paint');

    var paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2.0
      ..color = Color.fromRGBO(128, 0, 128, 100)
      ..isAntiAlias = false;

      if(!_backdropDrawn) {
        _queueBackdropSquares(500, size);
        _backdropDrawn = true;
      }

      _rectangles.forEach((rectangle) => canvas.drawRect(
        rectangle, 
        paint..color = _getRandomColor()
      ));

      canvas.save();
      canvas.restore();
    }
  
    @override
    bool shouldRepaint(covariant CustomPainter oldDelegate) => true;

    Color _getRandomColor() {
      int randomRGBValue() => Random().nextInt(255);
      return Color.fromRGBO(
        randomRGBValue(),
        randomRGBValue(),
        randomRGBValue(),
        0.95
      );
    }

    void _queueBackdropSquares(int count, Size screenSize) {
      List.generate(count, (index) => index)
          .forEach((i) => _queueRandomSquare(screenSize, notifyListeners: false));

      notifyListeners();
    }

    void _queueRandomSquare(Size screenSize, {bool notifyListeners = true}) {
      final x = Random().nextInt(screenSize.width.truncate());
      final y = Random().nextInt(screenSize.height.truncate());
      final a = Random().nextInt((screenSize.shortestSide / 5).truncate());
            
      queueSquare(
        position: Offset(x.toDouble(), y.toDouble()),
        size: Size.square(a.toDouble()),
        notifyListeners: notifyListeners
      );
    }

    Rect _buildSquare({ required Offset position, required Size size }) => Rect.fromPoints(
      size.topLeft(position),
      size.bottomRight(position)
    );

    void queueSquare({
      required Offset position, 
      required Size size,
      bool notifyListeners = true
    }) {
      final rect = _buildSquare(position: position, size: size);

      _rectangles.add(rect);
      if (notifyListeners) {
        this.notifyListeners();
      }
    }
}