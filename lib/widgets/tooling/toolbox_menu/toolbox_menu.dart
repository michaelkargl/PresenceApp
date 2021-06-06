
import 'package:flutter/cupertino.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector.dart';

class ToolboxMenu extends StatefulWidget {
  
  @override
  _ToolboxMenuState createState() => _ToolboxMenuState();
}

class _ToolboxMenuState extends State<ToolboxMenu> {
  String _selectedTool = 'None';
  int rerenderCount = 0;

  void selectTool(String tool) {
    if( _selectedTool != tool ) {
      setState(() => _selectedTool = tool);
    }
  }

  @override
  Widget build(BuildContext context) {
    rerenderCount++;

    return Row(
      children: [
        ToolSelector(onToolSelected: selectTool),
        Text("$rerenderCount "),
        Text('Selected: $_selectedTool'),
      ]);
  }
}