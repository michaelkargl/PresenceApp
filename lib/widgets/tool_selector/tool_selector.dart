import 'package:flutter/material.dart';

class ToolSelector extends StatelessWidget {
  late final Function(String tool) _onToolSelected;

  ToolSelector({required Function(String) onToolSelected}) {
    this._onToolSelected = onToolSelected;
  }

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
    onPressed: () => _onToolSelected(label),
  );
}