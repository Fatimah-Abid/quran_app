import 'package:flutter/material.dart';
import 'surah.dart';
import 'package:quran/quran.dart' as quran;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> searchResults = [];
  List<Map<String, dynamic>> allSurahs = [];
  bool isSearching = false;
  FocusNode searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _initializeSurahsList();
    
    // Add listener to search as user types
    searchController.addListener(() {
      searchQuran(searchController.text);
    });
    
    // Set focus to search field when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      searchFocusNode.requestFocus();
    });
  }
  
  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  void _initializeSurahsList() {
    // Pre-populate the list of all surahs for faster searching
    allSurahs = List.generate(
      quran.totalSurahCount,
      (index) => {
        "index": index + 1,
        "name": quran.getSurahName(index + 1),
        "nameArabic": quran.getSurahNameArabic(index + 1),
        "nameEnglish": quran.getSurahNameEnglish(index + 1),
        "place": quran.getPlaceOfRevelation(index + 1),
        "versesCount": quran.getVerseCount(index + 1),
      },
    );
    
    // Initially show all surahs
    searchResults = List.from(allSurahs);
  }

  void searchQuran(String query) {
    setState(() {
      isSearching = query.isNotEmpty;
      query = query.trim().toLowerCase();
      
      if (query.isEmpty) {
        // Show all surahs when query is empty
        searchResults = List.from(allSurahs);
        return;
      }

      if (query.contains(":")) {
        // Handle Surah:Ayah format
        List<String> parts = query.split(":");
        int? surahIndex = int.tryParse(parts[0]);
        int? ayahIndex = int.tryParse(parts[1]);

        if (surahIndex != null && ayahIndex != null && 
            surahIndex > 0 && surahIndex <= quran.totalSurahCount &&
            ayahIndex > 0 && ayahIndex <= quran.getVerseCount(surahIndex)) {
          // Valid Surah:Ayah format - navigate directly
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Surah(
                surahIndex: surahIndex - 1,
                highlightAyah: ayahIndex,
                surahName: quran.getSurahNameArabic(surahIndex),
              ),
            ),
          );
          return;
        }
      }
      
      // Search by surah name, number, or partial match
      searchResults = allSurahs.where((surah) {
        final nameMatch = surah["name"].toString().toLowerCase().contains(query);
        final nameEnglishMatch = surah["nameEnglish"].toString().toLowerCase().contains(query);
        final indexMatch = surah["index"].toString() == query;
        
        return nameMatch || nameEnglishMatch || indexMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          "Search   Quran",
          style: TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF009688),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              focusNode: searchFocusNode,
              decoration: InputDecoration(
                hintText: "",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF009688)),
                suffixIcon: searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          searchController.clear();
                          FocusScope.of(context).requestFocus(searchFocusNode);
                        },
                      ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              ),
              onChanged: searchQuran,
              textInputAction: TextInputAction.search,
              onSubmitted: searchQuran,
            ),
          ),
          
          // Search Hint
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isSearching 
                      ? "${searchResults.length} results found" 
                      : "Enter surah name or number (e.g., 'Baqarah', '2') or specific verse (e.g., '2:255')",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Results List
          Expanded(
            child: searchResults.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 70,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "No matches found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Try another search term",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: searchResults.length,
                    itemBuilder: (context, index) {
                      final surah = searchResults[index];
                    
                      
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Surah(
                                  surahIndex: surah["index"] - 1,
                                  surahName: surah["nameArabic"].toString(),
                                  highlightAyah: null,
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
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
                                
                                // Surah Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              surah["nameEnglish"].toString(),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${surah["versesCount"]} verses",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Arabic Name
                                Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Text(
                                    surah["nameArabic"].toString(),
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontFamily: 'mushaf',
                                      fontSize: 20,
                                      color: Color(0xFF009688),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}