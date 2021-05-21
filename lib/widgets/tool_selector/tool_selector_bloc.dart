import 'dart:async';

abstract class IToolSelectorBloc {
  Stream<String> get selectedTool$;
  Sink<String> get selectedTool;
}


class ToolSelectorBloc implements IToolSelectorBloc {
  final StreamController<String> _selectedToolController = StreamController<String>();

  Stream<String> get selectedTool$ => _selectedToolController.stream;
  Sink<String> get selectedTool => _selectedToolController.sink;
}