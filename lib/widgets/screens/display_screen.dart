
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/display/display_painter.dart';

class DisplayScreen extends StatefulWidget {
  
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<DisplayScreen> {
  
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        child: CustomPaint(painter: DisplayPainter()),
      )
    )
  );
}