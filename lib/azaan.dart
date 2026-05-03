import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:quran_app/bookmark.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';


class AzanScreen extends StatefulWidget {
  const AzanScreen({super.key});

  @override
  State<AzanScreen> createState() => _AzanScreenState();
}

class _AzanScreenState extends State<AzanScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String _selectedReciter = 'reciter1';
  bool _isPlaying = false;
  int _currentIndex = 0;

  final Map<String, String> _reciters = {
    'reciter1': 'assets/audio/Ahmed Al Kourdi.mp3',
    'reciter2': 'assets/audio/Mohammed Al Damradach.mp3',
    'reciter3': 'assets/audio/Rabih Ibn Darah Al Jazairi.mp3',
  };

  final Map<String, String> _reciterNames = {
    'reciter1': 'Ahmed Al Kourdi',
    'reciter2': 'Mohammed Al Damradach',
    'reciter3': 'Rabih Ibn Darah Al Jazairi',
  };

  @override
  void initState() {
    super.initState();
    
    // Set up audio player listener
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.playing) {
        setState(() => _isPlaying = true);
      } else {
        setState(() => _isPlaying = false);
      }
    });
    
    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() => _isPlaying = false);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playAzan() async {
    try {
      final filePath = _reciters[_selectedReciter]!;
      
      if (_isPlaying) {
        await _audioPlayer.stop();
      } else {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(filePath.replaceFirst('assets/', '')));
      }
    } catch (e) {
      _showErrorSnackBar('Error playing Azan. Please try again.');
    }
  }
  
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Adhan',
          style: TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF009688),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Arabic Azan Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Adhan in Arabic:',
                      style: TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF009688),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'الله أكبر الله أكبر\nأشهد أن لا إله إلا الله\nأشهد أن محمدًا رسول الله\nحي على الصلاة\nحي على الفلاح\nالله أكبر الله أكبر\nلا إله إلا الله',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Reciter selection
                    const Text(
                      'Select Reciter:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF009688),
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    // Reciter dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        value: _selectedReciter,
                        isExpanded: true,
                        underline: const SizedBox(),
                        icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF009688)),
                        items: _reciters.keys.map((reciter) {
                          return DropdownMenuItem(
                            value: reciter,
                            child: Text(_reciterNames[reciter] ?? reciter),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedReciter = value!);
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Play button
                    ElevatedButton.icon(
                      onPressed: _playAzan,
                      icon: Icon(_isPlaying ? Icons.stop : Icons.play_arrow),
                      label: Text(_isPlaying ? 'Stop Adhan' : 'Play Adhan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF009688),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Urdu Azan Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    Text(
                      'Adhan in Urdu:',
                      style: TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF009688),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'اللہ اکبر اللہ اکبر، میں گواہی دیتا ہوں کہ اللہ کے سوا کوئی معبود نہیں، میں گواہی دیتا ہوں کہ محمد صلی اللہ علیہ وسلم اللہ کے رسول ہیں، آؤ نماز کی طرف، آؤ کامیابی کی طرف، اللہ اکبر اللہ اکبر، کوئی معبود نہیں سوائے اللہ کے',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // English Translation Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    Text(
                      'Adhan in English:',
                      style: TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF009688),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Allah is Greater, Allah is Greater\n'
                      'I bear witness that there is no god except Allah\n'
                      'I bear witness that Muhammad is the Messenger of Allah\n'
                      'Come to Prayer\n'
                      'Come to Success\n'
                      'Allah is Greater, Allah is Greater\n'
                      'There is no god except Allah',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Meaning Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'About Adhan:',
                      style: TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF009688),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'The Adhan is the Islamic call to prayer, recited by the muezzin at prescribed times of the day. The adhan is called out by a muezzin from the mosque five times a day, traditionally from the minaret, summoning Muslims for mandatory worship (salat). A second call, known as the iqama, then summons Muslims to line up for the beginning of the prayers.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation Bar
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