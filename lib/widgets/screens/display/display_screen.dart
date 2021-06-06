import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_item.dart';
import 'package:hello_mqtt/widgets/tooling/toolbox_menu/toolbox_menu.dart';
import 'package:hello_mqtt/widgets/tooling/toolbox_menu/toolbox_menu_item.dart';
import 'package:hello_mqtt/widgets/tooling/tools.dart';

import 'display_canvas.dart';

class DisplayScreen extends StatefulWidget {
  late final IDisplayScreenBloc _displayScreenBloc; // ignore: unused_field
  late final IDisplayCanvasBloc _displayCanvasBloc;
  
  DisplayScreen(
    this._displayCanvasBloc, 
    this._displayScreenBloc, 
  );

  @override
  State<StatefulWidget> createState() => _State(
    _displayCanvasBloc, _displayScreenBloc
  );
}

class _State extends State<DisplayScreen> {
  late final IDisplayScreenBloc _displayScreenBloc; // ignore: unused_field
  late final IDisplayCanvasBloc _displayCanvasBloc;
  late final ToolboxMenuItem menuItem;

  _State(
    this._displayCanvasBloc,
    this._displayScreenBloc,
  );   

  @override
  void initState() {
    super.initState();

    _displayScreenBloc.drawBackgroundSink.add(null);

    menuItem = ToolboxMenuItem(
      toolItems: UnmodifiableListView([
        ToolSelectorItem(tool: Tools.Square, icon: Icons.crop_square, name: "Square_"),
        ToolSelectorItem(tool: Tools.Text, icon: Icons.text_rotation_none, name: "Text_"),
      ])
    );
    
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    // TODO: Clarify why exactly this is needed
    // TODO: https://flutter.dev/docs/development/ui/layout/constraints
    body: SizedBox.expand(
      child: Container(
        child: Column(
          children: [
            ToolboxMenu(menuItem),
            Expanded(child: DisplayCanvas(_displayCanvasBloc)),
          ],
        )
      )
    ) 
  );

}