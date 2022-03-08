import 'dart:developer';
import 'dart:ui';
import 'package:hello_mqtt/common/color_extensions.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:http/http.dart' as http;


class ZubeHudControlService {
  final IUnitOfWork _unitOfWork;

  ZubeHudControlService(
    this._unitOfWork
  );

  Future<void> setHudColor(Color color) async {
      final settings = await _unitOfWork.mqttRepository.getSingle();
      final uri = _buildRequestUri(settings!.cubeHttpAddress!);
      final headers = { "content-type": "application/json" };
      final body = _buildRequestBody(color);

      final response = await http.post(
        uri,
        headers: headers, 
        body: body
      );
      
      log(response.body);

      if (response.statusCode != 200) {
        throw Exception('Status code ${response.statusCode} received. Failed to set led color.');
      }
  }

  Uri _buildRequestUri(String baseUrl) => Uri.parse("$baseUrl/hud");  
  String _buildRequestBody(Color color) => '{'
    '"top": "${color.red}",'
    '"bottom": "${color.green}",'
    '"rgbhex": "${color.toHex(includeAlpha: false, leadingHashSign: false)}"'
  '}';
}