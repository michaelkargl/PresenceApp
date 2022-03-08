import 'dart:convert';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hello_mqtt/color/color_publisher.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'http_color_publisher_test.mocks.dart';

@GenerateMocks([Client])
void main() {

  group("HttpColorPublisher", () {
    test('Assert request body is valid', () {
      // given
      final uri = Uri.parse("http://localhost");
      final client = MockClient();
      final publisher = HttpColorPublisher(client, uri);
      var color = Color.fromARGB(0, 50, 100, 150);

      when(client.post(any, body: anyNamed('body')))
        .thenAnswer((_) => Future.value(Response("OK", 200)));

      //when
      publisher.publish(color);

      //then
      var arguments = verify(client.post(uri, body: captureAnyNamed('body'))).captured;
      var bodyArg = arguments.first as String;

      var requestJson = jsonDecode(bodyArg);
      expect(requestJson?['r'], color.red);
      expect(requestJson?['g'], color.green);
      expect(requestJson?['b'], color.blue);

    });
  });
}
