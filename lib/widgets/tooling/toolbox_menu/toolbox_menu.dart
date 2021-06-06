
import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_item.dart';
import 'package:hello_mqtt/widgets/tooling/tools.dart';

class ToolboxMenu extends StatefulWidget {
  
  @override
  _ToolboxMenuState createState() => _ToolboxMenuState();
}

class _ToolboxMenuState extends State<ToolboxMenu> {
  ToolSelectorItem? _selectedTool;
  int rerenderCount = 0;
  final List<ToolSelectorItem> selectorItems = [];

  @override
  void initState() {
    super.initState();

    selectorItems.addAll([
      ToolSelectorItem(tool: Tools.Square, icon: Icons.crop_square, name: "Square_"),
      ToolSelectorItem(tool: Tools.Text, icon: Icons.text_rotation_none, name: "Text_"),
    ]);
  }

  void selectTool(ToolSelectorItem tool) {
    if( _selectedTool != tool ) {
      setState(() => _selectedTool = tool);
    }
  }

  @override
  Widget build(BuildContext context) {
    rerenderCount++;

    return Row(
      children: [
        ToolSelector(UnmodifiableListView(selectorItems), onToolSelected: selectTool),
        Text("$rerenderCount "),
        Text('Selected: $_selectedTool'),
      ]);
  }
}