import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/bookmark.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';


class ProphetsListScreen extends StatefulWidget {
  const ProphetsListScreen({super.key});

  @override
  State<ProphetsListScreen> createState() => _ProphetsListScreenState();
}

class _ProphetsListScreenState extends State<ProphetsListScreen> {
  int _currentIndex = 0; // For bottom navigation
  final Map<String, String> htmlFileTitles = {
    'adam.html': 'Hazrat Adam (A.S)',
    'Ibrahim.html': 'Hazrat Ibrahim (A.S)',
    'moses.html': 'Hazrat Musa (A.S)',
    'Isa_Ibn_Maryam.html': 'Hazrat Isa Ibn Maryam (A.S)',
    'muhammad.html': 'Hazrat Muhammad (S.A.W)',
    'ishaq.html': 'Hazrat Ishaq (A.S)',
    'ismael.html': 'Hazrat Ismael (A.S)',
    'dawud.html': 'Hazrat Dawud (A.S)',
    'yahya.html': 'Hazrat Yahya (A.S)',
    'yunus.html': 'Hazrat Yunus (A.S)',
    'yaqub.html': 'Hazrat Yaqub (A.S)',
    'shuaib.html': 'Hazrat Shuaib (A.S)',
    'sulayman.html': 'Hazrat Sulayman (A.S)',
    'zakaria.html': 'Hazrat Zakaria (A.S)',
    'lut.html': 'Hazrat Lut (A.S)',
    'nuh.html': 'Hazrat Nuh (A.S)',
    'salih.html': 'Hazrat Salih (A.S)',
    'idris.html': 'Hazrat Idris (A.S)',
    'harun.html': 'Hazrat Harun (A.S)',
    'alyas.html': 'Hazrat Alyas (A.S)',
    'Al-Yassa.html': 'Hazrat Al-Yassa (A.S)',
    'ayyub.html': 'Hazrat Ayyub (A.S)',
  };

  @override
  Widget build(BuildContext context) {
    final List<String> htmlFiles = htmlFileTitles.keys.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Prophets',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF009688),
      ),
      body: ListView.separated(
        itemCount: htmlFiles.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final file = htmlFiles[index];
          final title = htmlFileTitles[file] ?? file;

          return ListTile(
            title: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF009688),
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFF009688),
              size: 16,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HtmlViewerScreen(
                    fileName: file,
                    title: title,
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => HomeScreen()));
          } else if (index == 1) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => BookmarksScreen()));
          } else if (index == 2) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()));
          } else if (index == 3) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => SignUpScreen()));
          }
        },
        selectedItemColor: const Color(0xFF009688),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Bookmark'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HtmlViewerScreen extends StatelessWidget {
  final String fileName;
  final String title;

  const HtmlViewerScreen({
    super.key,
    required this.fileName,
    required this.title,
  });

  Future<String> loadHtmlFile(String filePath) async {
    try {
      return await rootBundle.loadString(filePath);
    } catch (e) {
      throw Exception('Error loading HTML file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF009688),
      ),
      body: FutureBuilder<String>(
        future: loadHtmlFile('assets/prophets/$fileName'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF009688)),
              )
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error loading file: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          } else {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Html(
                  data: snapshot.data,
                  style: {
                    "body": Style(
                      fontSize: FontSize(16.0),
                      lineHeight: LineHeight(1.5),
                    ),
                    "h1, h2, h3": Style(
                      color: const Color(0xFF009688),
                    ),
                  },
                ),
              ),
            );
          }
        },
      ),
    );
  }
}