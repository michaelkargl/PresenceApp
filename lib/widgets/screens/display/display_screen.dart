import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/widgets/screens/display/display_screen_bloc.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:hello_mqtt/widgets/tool_selector/tool_selector.dart';
import 'package:hello_mqtt/widgets/tool_selector/tool_selector_bloc.dart';

import 'display_canvas.dart';

class DisplayScreen extends StatefulWidget {
  late final IDisplayScreenBloc _displayScreenBloc; // ignore: unused_field
  late final IDisplayCanvasBloc _displayCanvasBloc;
  late final IToolSelectorBloc _toolSelectorBloc;
  
  DisplayScreen(
    this._displayCanvasBloc, 
    this._displayScreenBloc, 
    this._toolSelectorBloc
  );

  @override
  State<StatefulWidget> createState() => _State(
    _displayCanvasBloc, _displayScreenBloc, _toolSelectorBloc
  );
}

class _State extends State<DisplayScreen> {
  late final IDisplayScreenBloc _displayScreenBloc; // ignore: unused_field
  late final IDisplayCanvasBloc _displayCanvasBloc;
  late final IToolSelectorBloc _toolSelectorBloc;

  _State(
    this._displayCanvasBloc,
    this._displayScreenBloc,
    this._toolSelectorBloc
  );

  @override
  void initState() {
    _displayScreenBloc.drawBackgroundSink.add(null);

    _toolSelectorBloc.selectedTool$.distinct().listen((tool) {
      print("Selected tool: $tool");
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    // TODO: Clarify why exactly this is needed
    // TODO: https://flutter.dev/docs/development/ui/layout/constraints
    body: SizedBox.expand(
      child: Container(
        child: Column(
          children: [
            ToolSelector(_toolSelectorBloc),
            Expanded(child: DisplayCanvas(_displayCanvasBloc)),
          ],
        )
      )
    ) 
  );

}