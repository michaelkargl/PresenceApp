
import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_item.dart';
import 'package:hello_mqtt/widgets/tooling/toolbox_menu/toolbox_menu_item.dart';

class ToolboxMenu extends StatefulWidget {
  late final ToolboxMenuItem menuItem;

  ToolboxMenu(this.menuItem);
  
  @override
  _ToolboxMenuState createState() => _ToolboxMenuState();
}

class _ToolboxMenuState extends State<ToolboxMenu> {
  ToolSelectorItem? _selectedTool;
  int rerenderCount = 0;
  

  @override
  void initState() {
    super.initState();
  }

  void selectTool(ToolSelectorItem tool) {
    if( _selectedTool != tool ) {
      setState(() => _selectedTool = tool);
    }
  }

  UnmodifiableListView<ToolSelectorItem> get toolSelectorItems =>  widget.menuItem.toolItems;
  

  @override
  Widget build(BuildContext context) {
    rerenderCount++;

    return Row(
      children: [
        ToolSelector(toolSelectorItems, onToolSelected: selectTool),
        Text("$rerenderCount "),
        Text('Selected: $_selectedTool'),
      ]);
  }
}