import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

// 1. Ubah menjadi StatefulWidget
class GooglePage extends StatefulWidget {
  const GooglePage({super.key});

  @override
  State<GooglePage> createState() => _GooglePageState();
}

class _GooglePageState extends State<GooglePage> {
  // 2. Buat controller sebagai variabel di dalam State
  late final WebViewController _controller;
  bool _isLoading = true; // 3. Tambahkan status loading

  @override
  void initState() {
    super.initState();

    // 4. Inisialisasi controller SATU KALI di initState
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            // 5. Tampilkan loading spinner saat halaman mulai dimuat
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            // 6. Sembunyikan loading spinner saat halaman selesai
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            // Opsional: Tangani error
            debugPrint('Page error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse('https://www.google.com'));
  }

  @override
  Widget build(BuildContext context) {
    // 7. Gunakan Stack untuk menumpuk loading spinner di atas WebView
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        
        // 8. Tampilkan loading spinner jika _isLoading == true
        if (_isLoading)
          const Center(
            child: CircularProgressIndicator(),
          ),
      ],
    );
  }
}