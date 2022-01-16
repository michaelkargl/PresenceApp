
import 'dart:ui';

import 'package:http/http.dart';

abstract class IColorPublisher {
  Future<void> publish(Color color);
}


class HttpColorPublisher implements IColorPublisher {
  final Uri _uri;
  final Client _httpClient;

  HttpColorPublisher(this._httpClient, this._uri);
  
  @override
  Future<void> publish(Color color) => _httpClient.post(
    _uri, 
    body: _buildRequestBody(color)
  );

  String _buildRequestBody(Color color) => '{'
    '"r":${color.red},'
    '"g":${color.green},'
    '"b":${color.blue}'
  '}';
}