import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/tool_selector/tool_selector_bloc.dart';

class ToolSelector extends StatelessWidget {
  late final IToolSelectorBloc _toolSelectorBloc;

  ToolSelector(this._toolSelectorBloc);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _buildButtons(Icons.crop_square, label: "Square"),
      _buildButtons(Icons.text_rotation_none, label: "Text"),
    ]
  );

  Widget _buildButtons(IconData icon, {required label}) => OutlinedButton.icon(
    icon: Icon(icon),
    label: Text(label),
    onPressed: () => _toolSelectorBloc.selectedTool.add(label),
  );
}