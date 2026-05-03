import 'package:flutter/material.dart';
import 'package:quran_app/home_screen.dart';
import 'surah.dart';
import 'surah_model.dart';
import 'package:quran/quran.dart' as quran;
import 'favsurah.dart';
// Add these imports for the navigation pages
import 'bookmark.dart';
import 'setting.dart';
import 'sign_up.dart';

class Surahlist extends StatefulWidget {
  const Surahlist({super.key});

  @override
  State<Surahlist> createState() => _SurahlistState();
}

class _SurahlistState extends State<Surahlist> {
  List<FavouriteSurah> favourites = [];
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  // Add variable to track the current bottom navigation index
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      setState(() {
        searchQuery = searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void toggleFavourite(int index) {
    final existingIndex = favourites.indexWhere((f) => f.index == index);
    setState(() {
      if (existingIndex >= 0) {
        favourites.removeAt(existingIndex);
      } else {
        favourites.add(FavouriteSurah(
          index: index,
          name: quran.getSurahName(index + 1),
          nameArabic: quran.getSurahNameArabic(index + 1),
          nameEnglish: quran.getSurahNameEnglish(index + 1),
          place: quran.getPlaceOfRevelation(index + 1),
        ));
      }
    });
  }

  bool isFavourite(int index) {
    return favourites.any((f) => f.index == index);
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredSurahs = [];

    for (int i = 0; i < quran.totalSurahCount; i++) {
      var surah = {
        "index": i + 1,
        "name": quran.getSurahName(i + 1),
        "nameArabic": quran.getSurahNameArabic(i + 1),
        "nameEnglish": quran.getSurahNameEnglish(i + 1),
        "place": quran.getPlaceOfRevelation(i + 1),
      };

      if (searchQuery.isEmpty ||
          surah["name"].toString().toLowerCase().contains(searchQuery) ||
          surah["nameEnglish"].toString().toLowerCase().contains(searchQuery)) {
        filteredSurahs.add(surah);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          "القرآن الکریم",
          style: TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF009688),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavouriteScreen(
                    favourites: favourites,
                    onFavouriteUpdated: (updatedList) {
                      setState(() {
                        favourites.clear();
                        favourites.addAll(updatedList);
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search Surah',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF009688)),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => searchController.clear(),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide:
                      const BorderSide(color: Color(0xFF009688), width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),

          // Surah Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  '${filteredSurahs.length} Surahs',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                // You can add filter options here
              ],
            ),
          ),

          // Surahs List
          Expanded(
            child: filteredSurahs.isEmpty
                ? const Center(
                    child: Text(
                      'No surahs found',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemCount: filteredSurahs.length,
                    itemBuilder: (context, index) {
                      var surah = filteredSurahs[index];
                      bool isMeccan = surah["place"].toString() == "Meccan";

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 6.0),
                        child: Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          elevation: 2,
                          shadowColor: const Color.fromRGBO(0, 0, 0, 0.1),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Surah(
                                    surahIndex: (surah["index"] as int) - 1,
                                    surahName: surah["nameArabic"].toString(),
                                    highlightAyah: null,
                                  ),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(16),
                            splashColor: const Color(0x1A009688),
                            highlightColor: const Color(0x0F009688),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Surah Number
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEDF7F6),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        surah["index"].toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF009688),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  // Surah Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              surah["nameEnglish"].toString(),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: isMeccan
                                                    ? const Color(0xFFFFF3E0)
                                                    : const Color(0xFFE3F2FD),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                surah["place"].toString(),
                                                style: TextStyle(
                                                  color: isMeccan
                                                      ? const Color(0xFFE65100)
                                                      : const Color(0xFF0D47A1),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          surah["name"].toString(),
                                          style: const TextStyle(
                                            fontFamily: 'mushaf',
                                            fontSize: 14,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Arabic Name and Favorite
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Directionality(
                                        textDirection: TextDirection.rtl,
                                        child: Text(
                                          surah["nameArabic"].toString(),
                                          style: const TextStyle(
                                            color: Color(0xFF009688),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      IconButton(
                                        icon: Icon(
                                          isFavourite(surah["index"] - 1)
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: Colors.redAccent,
                                          size: 22,
                                        ),
                                        constraints: const BoxConstraints(),
                                        padding: EdgeInsets.zero,
                                        onPressed: () =>
                                            toggleFavourite(surah["index"] - 1),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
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
