import 'dart:convert';
import 'package:flutter/services.dart';

Future<List<String>> getHtmlFiles() async {
  final manifestContent = await rootBundle.loadString('AssetManifest.json');
  final Map<String, dynamic> manifestMap = json.decode(manifestContent);

  // Sirf `/assets/html/` folder ki files extract karein
  List<String> htmlFiles = manifestMap.keys
      .where((String key) =>
          key.startsWith('assets/science/') && key.endsWith('.html'))
      .toList();

  return htmlFiles;
}
