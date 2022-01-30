import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hello_mqtt/color/color_publisher.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen_bloc.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'color_screen_bloc.mocks.dart';

@GenerateMocks([IColorPublisher])
void main() {
  group("ColorScreenBloc", () {
    test("Assert publisher called when color sink receives value", () async {
      // given
      var publisher = MockIColorPublisher();
      var bloc = ColorScreenBloc(publisher);
      var color = Color(0xaabbcc);

      // when
      var firstColor$ = bloc.colorStream.first.then((color) {
        print("Received color: $color");
        verify(publisher.publish(color)).called(1);
      });

      bloc.colorSink.add(color);

      await firstColor$;
    });
  });
}