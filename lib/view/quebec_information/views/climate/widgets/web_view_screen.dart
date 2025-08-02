import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ExtraWidget extends StatefulWidget {
  int? cityId;

  ExtraWidget({super.key, this.cityId});

  @override
  ExtraWidgetState createState() => ExtraWidgetState();
}

class ExtraWidgetState extends State<ExtraWidget> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..enableZoom(false)
      ..setOnScrollPositionChange((ScrollPositionChange scrollPositionChange) {
        debugPrint(
          'Scroll position change to x = ${scrollPositionChange.x}, y = ${scrollPositionChange.y}',
        );
      })
      ..loadRequest(
          Uri.parse('https://openweathermap.org/city/${widget.cityId}'));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: WebViewWidget(controller: _controller),
      ),
    );
  }
}
