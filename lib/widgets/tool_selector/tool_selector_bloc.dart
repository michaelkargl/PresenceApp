import 'dart:async';

abstract class IToolSelectorBloc {
  Stream<String> get selectedTool$;
  Sink<String> get selectedTool;
}


@Deprecated('Replaced by callbacks')
class ToolSelectorBloc implements IToolSelectorBloc {
  final _selectedToolController = StreamController<String>.broadcast();

  Stream<String> get selectedTool$ => _selectedToolController.stream;
  Sink<String> get selectedTool => _selectedToolController.sink;
}