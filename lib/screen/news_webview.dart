import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsWebview extends StatelessWidget {
  final String url;
  NewsWebview({required this.url, super.key});

  late WebViewController control = WebViewController()
    ..loadRequest(Uri.parse(url));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Web View")),
      body: WebViewWidget(controller: control),
    );
  }
}
