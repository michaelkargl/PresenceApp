import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'display/DisplayCanvas.dart';

class DisplayScreen extends StatefulWidget {  
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<DisplayScreen> {

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: DisplayCanvas()
  );
}