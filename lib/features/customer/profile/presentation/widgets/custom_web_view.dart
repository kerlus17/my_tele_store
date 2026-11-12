import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:tele_store/core/extentions/context_extension.dart';

class CustomWebView extends StatefulWidget {
  const CustomWebView({required this.url, super.key});

  final String url;
  @override
  State<CustomWebView> createState() => _CustomWebViewState();
}

class _CustomWebViewState extends State<CustomWebView> {
  late final WebViewController _controller;
  bool isLoading = true;

  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: context.color.mainColor,
  appBar: AppBar(
    backgroundColor: context.color.mainColor,
    elevation: 0,
  ),
  body: Stack(
    children: [
      WebViewWidget(controller: _controller),
      if (isLoading)
        Center(
          child: CircularProgressIndicator(
            color: context.color.textColor,
          ),
        ),
    ],
  ),
);
  }
}
