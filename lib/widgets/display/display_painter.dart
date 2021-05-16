import 'dart:developer' as developer;
import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'canvas_element.dart';

abstract class IPainter {
  void queueCanvasElements(List<ICanvasElement> element);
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

      _elements.forEach((element) {
        if(element.color != null) {
          paint..color = element.color!;
        }
        _paintElement(canvas, element, paint);
      });
    }
  
    @override
    bool shouldRepaint(covariant CustomPainter oldDelegate) => true;

    void _paintElement(Canvas canvas, ICanvasElement element, Paint paint) {
      element.paint(canvas, paint);
    }

    void _queueCanvasElement(ICanvasElement element, { bool notifyListeners = true }) {
      _elements.add(element);
      
      if (notifyListeners) {
        this.notifyListeners();
      }
    }

    void queueCanvasElements(List<ICanvasElement> elements) {
      for(int i = 0; i < elements.length; i++) {
        final isLast = i == elements.length - 1;
        _queueCanvasElement(elements[i], notifyListeners: isLast);
      }
    }
}