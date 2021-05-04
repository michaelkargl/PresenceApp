import 'package:equatable/equatable.dart';

class MqttMessageRequest extends Equatable {
  final String topic;
  final String payload;

  MqttMessageRequest({this.topic, this.payload});

  Map<String, dynamic> toJson() => {'payload': payload, 'topic': topic};

  @override
  List<Object> get props => [this.topic, this.payload];
}
