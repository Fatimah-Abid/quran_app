import 'package:flutter/material.dart';
import 'surah.dart';
import 'surah_model.dart';

class FavouriteScreen extends StatefulWidget {
  final List<FavouriteSurah> favourites;
  final Function(List<FavouriteSurah>) onFavouriteUpdated;

  const FavouriteScreen({
    super.key, 
    required this.favourites, 
    required this.onFavouriteUpdated
  });

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  void _removeFromFavourites(int index) {
    setState(() {
      List<FavouriteSurah> updatedList = List.from(widget.favourites);
      updatedList.removeAt(index);
      widget.onFavouriteUpdated(updatedList);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Favourites",
          style: TextStyle(fontFamily: 'mushaf', color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: widget.favourites.isEmpty
          ? const Center(child: Text("No surah selected for Favourites"))
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: widget.favourites.length,
              separatorBuilder: (context, index) => const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
              itemBuilder: (context, index) {
                final surah = widget.favourites[index];
                final isMakkah = surah.place == "Meccan";
                
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Surah(
                            surahIndex: surah.index,
                            surahName: surah.nameArabic,
                            highlightAyah: null,
                          ),
                        ),
                      );
                    },
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F9F9),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text(
                          (surah.index + 1).toString(),
                          style: const TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    surah.nameEnglish,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isMakkah
                                          ? const Color(0xFFF8F9FA) 
                                          : const Color(0xFFF8F9FA),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      isMakkah ? "Makkah" : "Madinah",
                                      style: TextStyle(
                                        color: isMakkah
                                            ? Colors.blue.shade900
                                            : Colors.blue.shade900,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                surah.name,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          surah.nameArabic,
                          style: const TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () => _removeFromFavourites(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}