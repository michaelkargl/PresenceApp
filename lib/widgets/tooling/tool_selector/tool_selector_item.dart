import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/widgets/tooling/tools.dart';

class ToolSelectorItem extends Equatable {
  late final Tools tool;
  late final String name;
  late final IconData icon;

  ToolSelectorItem({
    required this.tool, 
    required this.name,
    required this.icon 
  });

  @override
  List<Object?> get props => [
    this.tool, 
    this.name, 
    this.icon 
  ];
}