import 'package:flutter/material.dart';
import 'package:flex_color_picker/flex_color_picker.dart' as flex;


class ColorPicker extends StatelessWidget {
  final void Function(Color color) _onColorSelected;

  ColorPicker({ required void Function(Color color) onColorSelected })
    : _onColorSelected = onColorSelected;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      flex.ColorPicker(
        onColorChanged: _onColorSelected,
        width: 40,
        height: 40,
        borderRadius: 4,
        spacing: 5,
        runSpacing: 5,
        wheelDiameter: 155,
        heading: Text(
          'Select color',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        subheading: Text(
          'Select color shade',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        wheelSubheading: Text(
          'Selected color and its shades',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        showMaterialName: true,
        showColorName: true,
        showColorCode: true,
        enableOpacity: false,
        materialNameTextStyle: Theme.of(context).textTheme.caption,
        colorNameTextStyle: Theme.of(context).textTheme.caption,
        colorCodeTextStyle: Theme.of(context).textTheme.caption,
        pickersEnabled: const <flex.ColorPickerType, bool>{
          flex.ColorPickerType.both: false,
          flex.ColorPickerType.primary: true,
          flex.ColorPickerType.accent: true,
          flex.ColorPickerType.bw: false,
          flex.ColorPickerType.custom: true,
          flex.ColorPickerType.wheel: true
        })
    ],
  );

}