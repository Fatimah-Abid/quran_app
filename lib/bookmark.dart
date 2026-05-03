import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_screen.dart';

class BookmarkManager {
  static const String _bookmarkKey = 'bookmarks';

  static Future<void> addBookmark(int surah, int verse, String text) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> bookmarks = await getBookmarks();
      if (bookmarks.any((b) => b['surah'] == surah && b['verse'] == verse)) {
        debugPrint('Bookmark already exists: Surah $surah, Verse $verse');
        return;
      }
      bookmarks.add({'surah': surah, 'verse': verse, 'text': text});
      bool success = await prefs.setString(_bookmarkKey, jsonEncode(bookmarks));
      debugPrint(
          'Added bookmark: Surah $surah, Verse $verse, Success: $success');
    } catch (e) {
      debugPrint('Error adding bookmark: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getBookmarks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? bookmarksJson = prefs.getString(_bookmarkKey);
      if (bookmarksJson == null || bookmarksJson.isEmpty) {
        debugPrint('No bookmarks found');
        return [];
      }
      final List<dynamic> decoded = jsonDecode(bookmarksJson);
      final result = decoded.cast<Map<String, dynamic>>();
      debugPrint('Bookmarks fetched: $result');
      return result;
    } catch (e) {
      debugPrint('Error fetching bookmarks: $e');
      return [];
    }
  }

  static Future<void> deleteBookmark(int surah, int verse) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> bookmarks = await getBookmarks();
      bookmarks.removeWhere((b) => b['surah'] == surah && b['verse'] == verse);
      bool success = await prefs.setString(_bookmarkKey, jsonEncode(bookmarks));
      debugPrint(
          'Deleted bookmark: Surah $surah, Verse $verse, Success: $success');
    } catch (e) {
      debugPrint('Error deleting bookmark: $e');
    }
  }
}

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  _BookmarksScreenState createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  Future<List<Map<String, dynamic>>>? _bookmarks;
  int _currentIndex = 1; // Set to 1 since this is the Bookmarks screen

  @override
  void initState() {
    super.initState();
    _bookmarks = BookmarkManager.getBookmarks();
  }

  Future<void> _refreshBookmarks() async {
    final bookmarks = await BookmarkManager.getBookmarks();
    setState(() {
      _bookmarks = Future.value(bookmarks);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bookmarks',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            color: Colors.teal,
          ),
        ),
        elevation: 4,
        shadowColor: Colors.black45,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshBookmarks,
        color: Colors.teal,
        backgroundColor: Colors.white,
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _bookmarks,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.teal),
                ),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${snapshot.error}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.bookmark_border,
                      color: Colors.teal,
                      size: 80,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No bookmarks found',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Add bookmarks from the Quran to see them here.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black45,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final bookmark = snapshot.data![index];
                return AnimatedOpacity(
                  opacity: 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Surah ${bookmark['surah']} - Ayah ${bookmark['verse']}",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  bookmark['text'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black87,
                                    fontFamily: 'fontqur',
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 28,
                            ),
                            onPressed: () async {
                              await BookmarkManager.deleteBookmark(
                                  bookmark['surah'], bookmark['verse']);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text('Bookmark removed'),
                                  duration: const Duration(seconds: 1),
                                  backgroundColor: Colors.teal,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                              _refreshBookmarks();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      // Added the Bottom Navigation Bar here
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => HomeScreen()));
          } else if (index == 1) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => BookmarksScreen()));
          } else if (index == 2) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()));
          } else if (index == 3) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => SignUpScreen()));
          }
        },
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bookmark), label: 'Bookmark'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
