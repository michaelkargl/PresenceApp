import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:http/http.dart' as http;



class ZubeLedControlService {
  final IUnitOfWork _unitOfWork;
  
  ZubeLedControlService(
    this._unitOfWork
  );

  Future<void> setLedColor(int ledId, Color color) async {    
    final settings = await _unitOfWork.mqttRepository.getSingle();

    final response = await http.post(
      _buildRequestUri(settings!.cubeHttpAddress!),
      headers: { "content-type": "application/json" }, 
      body: _buildRequestBody(ledId, color)
    );

    if (response.statusCode != 200) {
      throw Exception('Status code ${response.statusCode} received. Failed to set led color.');
    }

    log(response.body);
  }
  
  Uri _buildRequestUri(String baseUrl) => Uri.parse("$baseUrl/led");
  
  String _buildRequestBody(int ledId, Color color) => '{'
    '"id": $ledId,'
    '"r":${color.red},'
    '"g":${color.green},'
    '"b":${color.blue}'
  '}';
}