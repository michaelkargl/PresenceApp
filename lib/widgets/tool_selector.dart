import 'package:flutter/material.dart';

class ToolSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Row(
    children: [
      _buildButtons(Icons.crop_square, label: "Square"),
      _buildButtons(Icons.text_rotation_none, label: "Text"),
    ]
  );

  Widget _buildButtons(IconData icon, {String label = ''}) => OutlinedButton.icon(
    icon: Icon(icon),
    label: Text(label),
    onPressed: () { },
  );
}