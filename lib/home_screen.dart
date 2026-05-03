import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/ettiquettes.dart';
import 'package:quran_app/sign_up.dart';
import 'package:quran_app/solution_list_screen.dart';
import 'package:quran_app/supplications.dart';
import 'azaan.dart';
import 'bookmark.dart';
import 'search.dart';
import 'setting.dart';
import 'surahlist.dart';
import 'sciencelist.dart';
import 'prophets.dart';
import 'hadiths.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Row(
          children: [
            Image.asset(
              'assets/images/app-icon.png', // Make sure this path is correct
              width: 30,
              height: 30,
            ),
            const SizedBox(width: 10),
            const Text("My App"),
          ],
        ),
      ),
      body: const Center(child: Text("")),
    );
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _timeString = '';
  String _dateString = '';
  String _hijriDate = '';

  bool _showAllFeatures = false;

  Map<String, String> _prayerTimes = {
    'Fajr': '',
    'Dhuhr': '',
    'Asr': '',
    'Maghrib': '',
    'Isha': '',
  };

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _getPrayerTimes();
    Timer.periodic(const Duration(seconds: 1), (Timer t) => _updateTime());
  }

  void _updateTime() {
    final now = DateTime.now();
    final formatter = DateFormat('HH:mm');
    final dateFormatter = DateFormat('EEEE, d MMMM yyyy');
    final hijri = HijriCalendar.now();

    setState(() {
      _timeString = formatter.format(now);
      _dateString = dateFormatter.format(now);
      _hijriDate = hijri.toFormat("dd MMMM yyyy");
    });
  }

  Future<void> _getPrayerTimes() async {
    // Islamabad, Pakistan coordinates
    const double latitude = 33.6844;
    const double longitude = 73.0479;

    await _fetchPrayerTimes(latitude, longitude);
  }

  Future<void> _fetchPrayerTimes(double lat, double lon) async {
    try {
      final url =
          'https://api.aladhan.com/v1/timings?latitude=$lat&longitude=$lon&method=2';

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];

        setState(() {
          _prayerTimes = {
            'Fajr': timings['Fajr'] ?? '--:--',
            'Dhuhr': timings['Dhuhr'] ?? '--:--',
            'Asr': timings['Asr'] ?? '--:--',
            'Maghrib': timings['Maghrib'] ?? '--:--',
            'Isha': timings['Isha'] ?? '--:--',
          };
        });
      } else {
        debugPrint('Failed to fetch prayer times');

        setState(() {
          _prayerTimes = {
            'Fajr': '--:--',
            'Dhuhr': '--:--',
            'Asr': '--:--',
            'Maghrib': '--:--',
            'Isha': '--:--',
          };
        });
      }
    } catch (e) {
      debugPrint('Error fetching prayer times: $e');

      setState(() {
        _prayerTimes = {
          'Fajr': '--:--',
          'Dhuhr': '--:--',
          'Asr': '--:--',
          'Maghrib': '--:--',
          'Isha': '--:--',
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            actions: [
              IconButton(
                icon: Icon(Icons.search, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchScreen()),
                  );
                },
              ),
            ],
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.teal,
            flexibleSpace: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final isCollapsed =
                    constraints.maxHeight <= kToolbarHeight + 40;
                return FlexibleSpaceBar(
                  centerTitle: false,
                  title:
                      isCollapsed
                          ? Text(
                            _dateString,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          )
                          : null,
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Background image in teal area only
                      Image.asset(
                        'assets/images/teal-screen.png',
                        fit: BoxFit.cover,
                      ),
                      // Optional dark overlay for better readability
                      Container(
                        color: Colors.teal.withAlpha((0.15 * 255).toInt()),
                      ),
                      // Scrollable content over the background
                      SingleChildScrollView(
                        padding: const EdgeInsets.only(
                          top: 40,
                          left: 16,
                          right: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$_hijriDate • $_dateString',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    _timeString,
                                    style: const TextStyle(
                                      fontSize: 42,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Live Prayer Times',
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 80, //
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Prayer times without circular borders with corrected icons
                                    PrayerTimeRounded(
                                      name: 'Fajr',
                                      time: _prayerTimes['Fajr'] ?? '--:--',
                                      icon: Icons.wb_twilight,
                                    ),
                                    PrayerTimeRounded(
                                      name: 'Dhuhr',
                                      time: _prayerTimes['Dhuhr'] ?? '--:--',
                                      icon: Icons.wb_sunny,
                                    ),
                                    PrayerTimeRounded(
                                      name: 'Asr',
                                      time: _prayerTimes['Asr'] ?? '--:--',
                                      icon: Icons.sunny,
                                    ),
                                    PrayerTimeRounded(
                                      name: 'Maghrib',
                                      time: _prayerTimes['Maghrib'] ?? '--:--',
                                      icon: Icons.wb_twilight,
                                    ),
                                    PrayerTimeRounded(
                                      name: 'Isha',
                                      time: _prayerTimes['Isha'] ?? '--:--',
                                      icon: Icons.nightlight_round,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'All Features',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (_showAllFeatures)
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _showAllFeatures = false;
                                  });
                                },
                                child: Text(
                                  'Show Less',
                                  style: TextStyle(color: Colors.teal),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (!_showAllFeatures)
                          // Regular 5-icon grid when not expanded
                          GridView.count(
                            crossAxisCount: 5,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio:
                                1, // Ensures square items for better alignment
                            padding: EdgeInsets.zero,
                            children: [
                              _HoverFeatureButton(
                                icon: Icons.menu_book,
                                label: "Quran",
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Surahlist(),
                                    ),
                                  );
                                },
                              ),
                              _HoverFeatureButton(
                                icon: Icons.access_alarm,
                                label: "Adhan",
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const AzanScreen(),
                                    ),
                                  );
                                },
                              ),
                              _HoverFeatureButton(
                                icon: Icons.light_mode_rounded,
                                label: "Prophets",
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => ProphetsListScreen(),
                                    ),
                                  );
                                },
                              ),
                              _HoverFeatureButton(
                                icon: Icons.bookmark,
                                label: "Bookmarks",
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BookmarksScreen(),
                                    ),
                                  );
                                },
                              ),
                              _HoverFeatureButton(
                                icon: Icons.grid_view,
                                label: "All",
                                onTap: () {
                                  setState(() {
                                    _showAllFeatures = true;
                                  });
                                },
                              ),
                            ],
                          )
                        else
                          Column(
                            children: [
                              // First row - 5 items
                              GridView.count(
                                crossAxisCount: 5,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 12,
                                childAspectRatio: 1,
                                children: [
                                  _HoverFeatureButton(
                                    icon: Icons.menu_book,
                                    label: "Quran",
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => const Surahlist(),
                                        ),
                                      );
                                    },
                                  ),
                                  _HoverFeatureButton(
                                    icon: Icons.access_alarm,
                                    label: "Azaan",
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => const AzanScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                  _HoverFeatureButton(
                                    icon: Icons.light_mode_rounded,
                                    label: "Prophets",
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ProphetsListScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                  _HoverFeatureButton(
                                    icon: Icons.science,
                                    label: "Science",
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ScienceListScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                  _HoverFeatureButton(
                                    icon: Icons.gpp_good_rounded,
                                    label: "Supplications",
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                                  SupplicationsListScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              // Second row - 2 items centered
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: _HoverFeatureButton(
                                      icon: Icons.question_answer,
                                      label: "Solutions",
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) =>
                                                    SolutionsListScreen(),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _HoverFeatureButton(
                                      icon: Icons.diversity_2_rounded,
                                      label: "Ettiquetes",
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) =>
                                                    EttiquettesListScreen(),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  // Add 3 empty expanded widgets to center the 2 items
                                  const Expanded(child: SizedBox()),
                                  const Expanded(child: SizedBox()),
                                  const Expanded(child: SizedBox()),
                                ],
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hadiths of the Day',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 12),
                        HadithOfTheDay(),
                      ],
                    ),
                  ),
                ),
              ),
            ]),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BookmarksScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SignUpScreen()),
            );
          }
        },
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

/// Hover-enabled feature button widget
class _HoverFeatureButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _HoverFeatureButton({
    required this.icon,
    required this.label,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  State<_HoverFeatureButton> createState() => _HoverFeatureButtonState();
}

class _HoverFeatureButtonState extends State<_HoverFeatureButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final scale = _hovering ? 1.1 : 1.0;
    final backgroundColor = _hovering ? Colors.teal.shade700 : Colors.teal;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          transform: Matrix4.identity()..scale(scale),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(widget.icon, color: Colors.white, size: 28),
              ),
              const SizedBox(height: 8),
              Text(widget.label, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

// PrayerTimeRounded widget WITHOUT circular borders
class PrayerTimeRounded extends StatelessWidget {
  final String name;
  final String time;
  final IconData? icon;

  const PrayerTimeRounded({
    required this.name,
    required this.time,
    this.icon,
    super.key,
  });

  IconData _getDefaultIcon() {
    switch (name.toLowerCase()) {
      case 'fajr':
        return Icons.wb_twilight;
      case 'dhuhr':
        return Icons.wb_sunny;
      case 'asr':
        return Icons.sunny;
      case 'maghrib':
        return Icons.wb_twilight;
      case 'isha':
        return Icons.nightlight_round;
      default:
        return Icons.access_time;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? _getDefaultIcon(), // Use provided icon or default
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(height: 4),
            // Prayer name
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            // Prayer time
            Text(
              time,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
