import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

// 1. Ganti nama class
class PolmedPage extends StatefulWidget {
  const PolmedPage({super.key});

  @override
  State<PolmedPage> createState() => _PolmedPageState();
}

// 2. Ganti nama class State
class _PolmedPageState extends State<PolmedPage> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Page error: ${error.description}');
          },
        ),
      )
      // 3. Ganti URL
      ..loadRequest(Uri.parse('https://polmed.ac.id'));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (_isLoading)
          const Center(
            child: CircularProgressIndicator(),
          ),
      ],
    );
  }
}