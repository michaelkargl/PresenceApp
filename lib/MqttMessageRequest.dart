class MqttMessageRequest {
  String topic;
  String url;
  String payload;

  MqttMessageRequest({this.url, this.topic, this.payload});

  Map<String, dynamic> toJson() =>
      {
        'url': url,
        'payload': payload,
        'topic': topic
      };
}