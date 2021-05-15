import 'dart:developer' as developer;
import 'dart:math';
import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/widgets/display/canvas_rectangle.dart';

import 'canvas_element.dart';

abstract class IPainter {
  void queueCanvasElement(ICanvasElement element, { bool notifyListeners = true });
}

class DisplayPainter extends CustomPainter with ChangeNotifier implements IPainter {
  final List<ICanvasElement> _elements;

  DisplayPainter() : this.withElements([]);
  DisplayPainter.withElements(this._elements);

  @override
  void paint(Canvas canvas, Size size) {
    developer.log('Painting onto canvas with size: $size', name: 'DisplayPainter.paint');

    var paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2.0
      ..color = Color.fromRGBO(128, 0, 128, 100)
      ..isAntiAlias = false;

      if(_elements.isEmpty) {
        _queueBackdrop(1000, size);
      }
      
      _elements.forEach((element) {
        if(element.color != null) {
          paint..color = element.color!;
        }
        _paintElement(canvas, element, paint);
      });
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

    void _queueBackdrop(int count, Size screenSize) {
      List.generate(count, (index) => index)
          .forEach((i) => _queueRandomSquare(screenSize, notifyListeners: false));

      notifyListeners();
    }

    void _queueRandomSquare(Size screenSize, {bool notifyListeners = true}) {
      final x = Random().nextInt(screenSize.width.truncate());
      final y = Random().nextInt(screenSize.height.truncate());
      final a = Random().nextInt((screenSize.shortestSide / 5).truncate());
      final color = _getRandomColor();
          
      queueCanvasElement(
        CanvasRectangle(color, Offset(x.toDouble(), y.toDouble()), Size.square(a.toDouble())),
        notifyListeners: notifyListeners
       );
    }

    void _paintElement(Canvas canvas, ICanvasElement element, Paint paint) {
      element.paint(canvas, paint);
    }

    void queueCanvasElement(ICanvasElement element, { bool notifyListeners = true }) {
      _elements.add(element);
      
      if (notifyListeners) {
        this.notifyListeners();
      }
    }
}