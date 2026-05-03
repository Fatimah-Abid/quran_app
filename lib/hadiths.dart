import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
// ➊ Hadith model class
class Hadith {
  final int number;
  final String english;
  final String urdu;
  final String reference;

  Hadith({
    required this.number,
    required this.english,
    required this.urdu,
    required this.reference,
  });

  factory Hadith.fromJson(Map<String, dynamic> json) {
    return Hadith(
      number: json['number'],
      english: json['english'],
      urdu: json['urdu'],
      reference: json['reference'],
    );
  }
}

// ➋ Load Hadiths from JSON file
Future<List<Hadith>> loadHadiths() async {
  final String response = await rootBundle.loadString('assets/hadiths.json');
  final Map<String, dynamic> data = json.decode(response);
  final List<dynamic> hadithsJson = data['hadiths'];
  return hadithsJson.map((json) => Hadith.fromJson(json)).toList();
}

// ➌ Widget to display Hadith of the Day
class HadithOfTheDay extends StatefulWidget {
  const HadithOfTheDay({super.key});

  @override
  _HadithOfTheDayState createState() => _HadithOfTheDayState();
}

class _HadithOfTheDayState extends State<HadithOfTheDay> {
  late Future<List<Hadith>> _hadiths;

  @override
  void initState() {
    super.initState();
    _hadiths = loadHadiths();
  }

  int _todayIndex(int total) {
    final int day = DateTime.now().day;
    return (day - 1) % total;
  }

  @override
  Widget build(BuildContext context) {
  return FutureBuilder<List<Hadith>>(
    future: _hadiths,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError || snapshot.data == null || snapshot.data!.isEmpty) {
        return const Center(child: Text("Failed to load Hadiths"));
      } else {
        final hadiths = snapshot.data!;
        final hadith = hadiths[_todayIndex(hadiths.length)];

        return Center(  // Wrap the entire column inside a Center widget
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,  // Ensures the column size is only as large as its children
              children: [
                Text(
                  hadith.english,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                  textAlign: TextAlign.center, // Center the English text
                ),
                const SizedBox(height: 10),
                Text(
                  hadith.urdu,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                  textAlign: TextAlign.center, // Center the Urdu text
                ),
                const SizedBox(height: 10),
                Text(
                  hadith.reference,
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center, // Center the reference text
                ),
              ],
            ),
          ),
        );
      }
    },
  );
}
}