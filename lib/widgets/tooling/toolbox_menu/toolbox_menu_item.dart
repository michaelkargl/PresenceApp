import 'dart:collection';

import 'package:hello_mqtt/widgets/tooling/tool_selector/tool_selector_item.dart';

class ToolboxMenuItem {
  late final UnmodifiableListView<ToolSelectorItem> _toolItems;

  ToolboxMenuItem({required UnmodifiableListView<ToolSelectorItem> toolItems}) {
    this._toolItems = toolItems;
  }

   UnmodifiableListView<ToolSelectorItem> get toolItems => this._toolItems;


}