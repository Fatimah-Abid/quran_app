import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'bookmark.dart';
import 'package:quran/quran.dart' as quran;

import 'package:shared_preferences/shared_preferences.dart';

class Surah extends StatefulWidget {
  final String surahName;
  final int surahIndex;
  final int? highlightAyah;
  const Surah(
      {super.key,
      required this.surahIndex,
      required this.surahName,
      this.highlightAyah});

  @override
  State<Surah> createState() => _SurahState();
}

class _SurahState extends State<Surah> {
  List<dynamic> suras = [];
  List<dynamic> ayahs = [];
  String surahName = "";

  String selectedTranslation = 'both';
  List<String> translations = [];
  List<String> junagharhiTranslations = [];
  List<Map<String, dynamic>> bookmarks = [];

  IconData playpauseButton = Icons.play_circle_fill_rounded;
  bool isplaying = false;
  ScrollController scrollController = ScrollController();
  int? currentVerseIndex;
  List<Map<String, String>> verseDetails = [];

  AudioPlayer audioPlayer = AudioPlayer();
  double playbackSpeed = 1.0; // Default speed

  int? playingAyahIndex; //  Track current Ayah being played

  @override
  void initState() {
    super.initState();
    loadSurahData();
    loadBookmarks();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.highlightAyah != null) {
        scrollToAyah(widget.highlightAyah!);
      }
    });
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Future<void> loadSurahData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String scriptPath =
          prefs.getString('selected_script') ?? 'assets/quran.json';

      String selectedTranslation =
          prefs.getString('selected_translation') ?? 'both';
      // Load the selected Quran JSON file
      String surahJsonString = await rootBundle.loadString(scriptPath);
      final surahJsonData = jsonDecode(surahJsonString);
      final suraList = surahJsonData['suras'];

      // Ensure surah index is within range
      if (widget.surahIndex >= suraList.length) {
        print("Invalid Surah Index");
        return;
      }

      final surah = suraList[widget.surahIndex];
      final ayahList = surah['ayas'] as List;

      List<String> englishTranslations = [];
      List<String> urduTranslations = [];

      if (selectedTranslation == 'english' || selectedTranslation == 'both') {
        String tafseerJsonString =
            await rootBundle.loadString('assets/tafseer.json');
        final tafseerJsonData = jsonDecode(tafseerJsonString);
        final tafseerSuraList = tafseerJsonData['suras'];

        if (widget.surahIndex < tafseerSuraList.length) {
          final tafseerSurah = tafseerSuraList[widget.surahIndex];
          final tafseerAyahList = tafseerSurah['ayas'] as List;
          englishTranslations = tafseerAyahList
              .map((ayah) => ayah['translation'].toString().replaceAll(
                  RegExp(r'<fn id=".*?" index=".*?">(.*?)<\/fn>'), ''))
              .toList();
        }
      }

      if (selectedTranslation == 'urdu' || selectedTranslation == 'both') {
        String junagharhiJsonString =
            await rootBundle.loadString('assets/junaghari.json');
        final junagharhiJsonData = jsonDecode(junagharhiJsonString);
        final junagharhiSuraList = junagharhiJsonData['suras'];

        if (widget.surahIndex < junagharhiSuraList.length) {
          final junagharhiSurah = junagharhiSuraList[widget.surahIndex];
          final junagharhiAyahList = junagharhiSurah['ayas'] as List;
          urduTranslations = junagharhiAyahList
              .map((ayah) => ayah['translation'].toString().replaceAll(
                  RegExp(r'<fn id=".*?" index=".*?">(.*?)<\/fn>'), ''))
              .toList();
        }
      }

      if (mounted) {
        setState(() {
          ayahs = ayahList.map((ayah) => ayah['text'].toString()).toList();
          translations = englishTranslations;
          junagharhiTranslations = urduTranslations;
          surahName = surah['name'] ?? "Surah ${surah['index']}";
        });
      }
    } catch (e) {
      print("Error loading JSON: $e");
    }
  }

  Future<void> loadBookmarks() async {
    final bookmarkList = await BookmarkManager.getBookmarks();
    setState(() {
      bookmarks = bookmarkList;
    });
  }

  Future<void> toggleBookmark(int surah, int verse, String ayahText) async {
    final isBookmarked =
        bookmarks.any((b) => b['surah'] == surah && b['verse'] == verse);

    if (isBookmarked) {
      await BookmarkManager.deleteBookmark(surah, verse);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bookmark removed'),
          duration: Duration(seconds: 1),
        ),
      );
    } else {
      await BookmarkManager.addBookmark(surah, verse, ayahText);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bookmark added'),
          duration: Duration(seconds: 1),
        ),
      );
    }

    await loadBookmarks();
  }

  Future<void> loadTranslationPreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedTranslation = prefs.getString('selected_translation') ?? 'both';
    });
  }

  Future<void> setScriptAndReload(String newScriptPath) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_script', newScriptPath);
    await loadSurahData(); // load new script
  }

  final spans = <TextSpan>[];
  int lastMatchEnd = 0;

  void scrollToAyah(int ayahIndex) {
    scrollController.animateTo(
      ayahIndex * 100.0 - 50,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  Future<void> togglebutton() async {
    try {
      final audiourl = quran.getAudioURLBySurah(widget.surahIndex + 1);
      await audioPlayer.setUrl(audiourl);
      await audioPlayer.setSpeed(playbackSpeed);

      if (isplaying) {
        await audioPlayer.pause();
        setState(() {
          playpauseButton = Icons.play_circle_fill_rounded;
          isplaying = false;
        });
      } else {
        audioPlayer.positionStream.listen((position) {
          final verseIndex = (position.inSeconds /
                  (audioPlayer.duration?.inSeconds ?? 1) *
                  quran.getVerseCount(widget.surahIndex + 1))
              .floor();
          if (verseIndex != currentVerseIndex) {
            setState(() {
              currentVerseIndex = verseIndex;
              playingAyahIndex =
                  verseIndex; //  Highlight currently playing Ayah
            });
            scrollController.animateTo(
              verseIndex * 100.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            );
          }
        });

        await audioPlayer.play();
        setState(() {
          playpauseButton = Icons.pause_circle_rounded;
          isplaying = true;
        });
      }
    } catch (e) {
      print("Error while toggling audio: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.surahName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: ayahs.length,
                  itemBuilder: (context, index) {
                    bool isHighlighted = widget.highlightAyah != null &&
                        widget.highlightAyah == index + 1;
                    bool highlighted =
                        playingAyahIndex != null && playingAyahIndex == index;
                    final isBookmarked = bookmarks.any((b) =>
                        b['surah'] == widget.surahIndex + 1 &&
                        b['verse'] == index);
                    return GestureDetector(
                      onTap: () {
                        toggleBookmark(
                            widget.surahIndex + 1, index, ayahs[index]);
                      },
                      child: Card(
                        color: isHighlighted
                            ? Colors.yellow.shade200
                            : highlighted
                                ? Colors.green.shade200
                                : Colors.white,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                ayahs[index],
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontSize: 25,
                                  fontFamily: 'fontqur',
                                  color: Colors.teal,
                                ),
                              ),
                              const SizedBox(height: 10),

                              // English Translation
                              if ((selectedTranslation == 'english' ||
                                      selectedTranslation == 'both') &&
                                  index < translations.length) ...[
                                Text(
                                  translations[index],
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                      fontSize: 18, color: Colors.black54),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'The Clear Quran',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'fonttafseer',
                                    fontStyle: FontStyle.italic,
                                    color: Colors.black45,
                                  ),
                                ),
                              ],

                              const SizedBox(height: 10),

                              // Urdu Translation
                              if ((selectedTranslation == 'urdu' ||
                                      selectedTranslation == 'both') &&
                                  index < junagharhiTranslations.length) ...[
                                Text(
                                  junagharhiTranslations[index],
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                      fontSize: 18, color: Colors.black45),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'JunaGarhi',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'fonttafseer',
                                    fontStyle: FontStyle.italic,
                                    color: Colors.black45,
                                  ),
                                ),
                              ],

                              // No Translation Case
                              if (selectedTranslation == 'none') ...[
                                const SizedBox(height: 10),
                                const Text(
                                  "Translation not selected",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.red),
                                ),
                              ],

                              IconButton(
                                icon: Icon(
                                  isBookmarked
                                      ? Icons.bookmark
                                      : Icons.bookmark_border,
                                  color: Colors.teal,
                                ),
                                onPressed: () {
                                  toggleBookmark(widget.surahIndex + 1, index,
                                      ayahs[index]);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Audio Control Section
            Card(
              elevation: 6,
              shadowColor: Colors.teal,
              margin: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.replay_10, color: Colors.teal),
                    iconSize: 30,
                    onPressed: () async {
                      final position = audioPlayer.position;
                      final newPosition =
                          position - const Duration(seconds: 10);
                      await audioPlayer.seek(newPosition);
                    },
                  ),
                  IconButton(
                    icon: Icon(playpauseButton, color: Colors.teal),
                    iconSize: 40,
                    onPressed: togglebutton,
                  ),
                  IconButton(
                    icon: const Icon(Icons.forward_10, color: Colors.teal),
                    iconSize: 30,
                    onPressed: () async {
                      final position = audioPlayer.position;
                      final newPosition =
                          position + const Duration(seconds: 10);
                      await audioPlayer.seek(newPosition);
                    },
                  ),
                ],
              ),
            ),

            // Playback Speed Section
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.speed, color: Colors.teal),
                  onPressed: () {
                    setState(() {
                      playbackSpeed = playbackSpeed == 1.0 ? 1.5 : 1.0;
                    });
                  },
                ),
                Text(
                  playbackSpeed == 1.0 ? 'Normal Speed' : 'Fast Speed',
                  style: const TextStyle(color: Colors.teal),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
