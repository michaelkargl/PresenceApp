import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_item.dart';


class ToolSelector extends StatelessWidget {
  late final Function(ToolSelectorItem tool) _onToolSelected;
  late final UnmodifiableListView<ToolSelectorItem> _tools;

  ToolSelector(this._tools, {required Function(ToolSelectorItem) onToolSelected}) {
    this._onToolSelected = onToolSelected;
  }

  @override
  Widget build(BuildContext context) => Row(
    children: _tools.map(_buildButtons).toList()
  );

  Widget _buildButtons(ToolSelectorItem tool) => OutlinedButton.icon(
    icon: Icon(tool.icon),
    label: Text(tool.name),
    onPressed: () => _onToolSelected(tool),
  );
}