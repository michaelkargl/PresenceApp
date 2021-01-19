class MqttMessageRequest {
  String topic;
  String payload;

  MqttMessageRequest({this.topic, this.payload});

  Map<String, dynamic> toJson() =>
      {
        'payload': payload,
        'topic': topic
      };

  bool operator ==(other) => other is MqttMessageRequest
      && other.topic == this.topic
      && other.payload == this.payload;
}