import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppSettings extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => new _AppSettingsState();
}


class _AppSettingsState extends State<AppSettings> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            _buildTextWidget()
          ],
        )
      )
    );
  }

  Widget _buildTextWidget() {
    return Text('Hello Settings Screen');
  }

}
