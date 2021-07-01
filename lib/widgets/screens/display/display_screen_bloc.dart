import 'dart:developer' as developer;
import 'dart:async';
import 'dart:math';
import 'package:automap/automap.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/mappers/auto_map.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:hello_mqtt/widgets/display/canvas_element.dart';
import 'package:hello_mqtt/widgets/screens/display/display_canvas_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../display/canvas_rectangle.dart';
import '../../display/text_element.dart';

abstract class IDisplayScreenBloc {
  Sink<void> get drawBackgroundSink;
  
  Future<void> fetchSettingsAsync();
  Stream<MqttSettingsVm> get settings$;
}

class DisplayScreenBloc implements IDisplayScreenBloc, IDisposable {
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final IUnitOfWork _unitOfWork;
  final IDisplayCanvasBloc _displayCanvasBloc;
  final IAutomap<MqttSettings, MqttSettingsVm> _mapper;
  

  DisplayScreenBloc(this._displayCanvasBloc, this._unitOfWork, this._mapper) {
    final tapDownSubscription = _displayCanvasBloc.tapDownDetails$
    .distinct()
    .listen(_drawAtPosition);

    final backdropSubscription = ZipStream.zip2(
      _displayCanvasBloc.canvasSize$, 
      _drawBackground$, 
      (Size size, _) => size
    ).listen((size) {
      developer.log("Drawing background with size: $size", name: className);
      _queueBackdrop(100, size);
    });

    _subscriptions.add(tapDownSubscription);
    _subscriptions.add(backdropSubscription);
  }

  String get className => runtimeType.toString();
  
  final _drawBackgroundController = StreamController<void>(); // ignore: close_sinks
  final _mqttSettingsController = StreamController<MqttSettingsVm>.broadcast();

  @override
  Sink<void> get drawBackgroundSink => _drawBackgroundController.sink;
  Sink<MqttSettingsVm> get _settings => _mqttSettingsController.sink;

  Stream<void> get _drawBackground$ => _drawBackgroundController.stream;
  @override
  Stream<MqttSettingsVm> get settings$ => _mqttSettingsController.stream;


  List<StreamController<dynamic>> get _disposableControllers => [
    _drawBackgroundController,
  ];

  Color _getRandomColor() {
    int randomRGBValue() => Random().nextInt(255);
    double randomOpacity() => Random().nextDouble();

    return Color.fromRGBO(
      randomRGBValue(),
      randomRGBValue(),
      randomRGBValue(),
      randomOpacity()
    );
  }

  CanvasRectangle _createRandomRectangle(Size screenSize) {
    final maxWidth = (screenSize.shortestSide / 10).truncate();
    final x = Random().nextInt(screenSize.width.truncate());
    final y = Random().nextInt(screenSize.height.truncate());
    final a = Random().nextInt(maxWidth);
    final color = _getRandomColor();
    
    return CanvasRectangle(
      color, 
      Offset(x.toDouble(), y.toDouble()),
      Size.square(a.toDouble())
    );
  }

  void _queueCanvasElements(List<ICanvasElement> elements) => _displayCanvasBloc.elementsSink.add(
    elements
  );

  void _queueBackdrop(int count, Size screenSize) => _queueCanvasElements(
    List.generate(count, (index) => index)
        .map((_) => _createRandomRectangle(screenSize))
        .toList()
  );

  void _drawAtPosition(TapDownDetails details) => _queueCanvasElements([
    CanvasRectangle(Colors.black, details.localPosition, Size.square(50)), 
    CanvasText("🍄", details.localPosition, color: Colors.white, textScale: 3)
  ]);

  @override
  Future<void> fetchSettingsAsync() async {
    final settings = await _unitOfWork.mqttRepository
      .watch()
      .map(_mapper.map)
      .first;

    _settings.add(settings);
  }

  @override
  void dispose() {
    _subscriptions.forEach((s) => s.cancel());
    _disposableControllers.forEach((c) { 
      c.sink.close();
      c.close();
    });

    _disposableControllers.clear();
    _subscriptions.clear();
  }
}