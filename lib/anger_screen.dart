import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AngerHtmlScreen extends StatefulWidget {
  const AngerHtmlScreen({Key? key}) : super(key: key); // Added key parameter

  @override
  State<AngerHtmlScreen> createState() => _AngerHtmlScreenState(); // Fixed return type
}

class _AngerHtmlScreenState extends State<AngerHtmlScreen> {
  late WebViewController _controller;
  bool isLoading = true;
  String? htmlContent;

  @override
  void initState() {
    super.initState();
    _loadHtmlFromAssets();
    
    // Initialize controller here with newer WebView API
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
      );
  }

  Future<void> _loadHtmlFromAssets() async {
    try {
      // Load the HTML file from assets
      htmlContent = await rootBundle.loadString('assets/ettiquetes/Anger.html');
      
      if (mounted) {
        setState(() {
          isLoading = false;
        });
        
        // Load content into controller
        if (htmlContent != null) {
          _controller.loadHtmlString(htmlContent!);
        }
      }
      
      // Use debugPrint instead of print for logging
      debugPrint("HTML loaded successfully");
    } catch (e) {
      debugPrint("Error loading HTML: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
          htmlContent = "<html><body>Error loading content: $e</body></html>";
          _controller.loadHtmlString(htmlContent!);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Anger in Quran'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : WebViewWidget(controller: _controller), // Use WebViewWidget with controller
    );
  }
}