import 'dart:ui';
import 'paintable.dart';

abstract class ICanvasElement extends IPaintable {
  Color? get color;
  Offset get position;
}