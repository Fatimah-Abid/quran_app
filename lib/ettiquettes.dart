import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';
import 'bookmark.dart';


class EttiquettesListScreen extends StatefulWidget {
  const EttiquettesListScreen({super.key});

  @override
  State<EttiquettesListScreen> createState() => _EttiquettesListScreenState();
}

class _EttiquettesListScreenState extends State<EttiquettesListScreen> {
  int _currentIndex = 0; // For bottom navigation
  String _searchQuery = '';
  TextEditingController _searchController = TextEditingController();

  final Map<String, Map<String, dynamic>> etiquetteCategories = {
    'Anger.html': {
      'title': 'Anger  Management',
      'arabicTitle': 'الغضب',
      'description': 'How to control anger and respond with wisdom in Islam',
      'icon': Icons.psychology,
      'color': Colors.teal,
      'category': 'Personal Character',
    },
    'Backbite.html': {
      'title': 'Avoiding  Backbiting',
      'arabicTitle': 'الغيبة',
      'description': 'The Islamic prohibition against speaking ill of others',
      'icon': Icons.speaker_notes_off,
      'color': Colors.teal,
      'category': 'Speech & Communication',
    },
    'Bribe.html': {
      'title': 'Corruption  and  Bribery',
      'arabicTitle': 'الرشوة',
      'description': 'Islamic teachings on avoiding corruption and dishonesty',
      'icon': Icons.money_off,
      'color': Colors.teal,
      'category': 'Business Ethics',
    },
    'Beleivers.html': {
      'title': 'Brotherhood  of  Believers',
      'arabicTitle': 'المؤمنون',
      'description': 'How believers should treat each other with respect',
      'icon': Icons.group,
      'color': Colors.teal,
      'category': 'Community Relations',
    },
    'Think.html': {
      'title': 'Mindful  Thinking',
      'arabicTitle': 'التفكير',
      'description': 'Islamic guidance on contemplation and reflection',
      'icon': Icons.lightbulb,
      'color':Colors.teal,
      'category': 'Personal Character',
    },
    'Fun.html': {
      'title': 'Halal  Entertainment',
      'arabicTitle': 'المرح',
      'description': 'Guidelines for permissible leisure and entertainment',
      'icon': Icons.celebration,
      'color': Colors.teal,
      'category': 'Lifestyle',
    },
    'Parents.html': {
      'title': 'Respect  for  Parents',
      'arabicTitle': 'الوالدين',
      'description': 'The importance of honoring and obeying parents',
      'icon': Icons.elderly,
      'color': Colors.teal,
      'category': 'Family Relations',
    },
    'Spy.html': {
      'title': 'Privacy  and  Spying',
      'arabicTitle': 'التجسس',
      'description': 'Respecting others\' privacy and avoiding suspicion',
      'icon': Icons.visibility_off,
      'color': Colors.teal,
      'category': 'Personal Conduct',
    },
    'Gossip.html': {
      'title': 'Avoiding  Gossip',
      'arabicTitle': 'النميمة',
      'description': 'The harmful effects of spreading rumors and gossip',
      'icon': Icons.record_voice_over,
      'color': Colors.teal,
      'category': 'Speech & Communication',
    },
    'Lie.html': {
      'title': 'Truthfulness',
      'arabicTitle': 'الصدق',
      'description': 'The importance of honesty and avoiding lies',
      'icon': Icons.verified,
      'color': Colors.teal,
      'category': 'Personal Character',
    },
    'Insult.html': {
      'title': 'Avoiding  Insults',
      'arabicTitle': 'السب',
      'description': 'Speaking kindly and avoiding hurtful words',
      'icon': Icons.sentiment_satisfied,
      'color': Colors.teal,
      'category': 'Speech & Communication',
    },
    'Guest.html': {
      'title': 'Hospitality',
      'arabicTitle': 'الضيافة',
      'description': 'The Islamic tradition of honoring guests',
      'icon': Icons.home,
      'color': Colors.teal,
      'category': 'Social Relations',
    },
    'Exult.html': {
      'title': 'Humility  and  Modesty',
      'arabicTitle': 'التواضع',
      'description': 'Avoiding arrogance and practicing humility',
      'icon': Icons.favorite,
      'color': Colors.teal,
      'category': 'Personal Character',
    },
  };

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Get filtered etiquettes based on search query
  List<MapEntry<String, Map<String, dynamic>>> getFilteredEtiquettes() {
    if (_searchQuery.isEmpty) {
      return etiquetteCategories.entries.toList();
    }
    
    return etiquetteCategories.entries.where((entry) {
      final etiquette = entry.value;
      return etiquette['title'].toString().toLowerCase().contains(_searchQuery) ||
             etiquette['description'].toString().toLowerCase().contains(_searchQuery) ||
             etiquette['category'].toString().toLowerCase().contains(_searchQuery) ||
             etiquette['arabicTitle'].toString().toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredEtiquettes = getFilteredEtiquettes();
    
    // Group etiquettes by category if not searching
    final Map<String, List<MapEntry<String, Map<String, dynamic>>>> groupedEtiquettes = {};
    
    if (_searchQuery.isEmpty) {
      for (var etiquette in filteredEtiquettes) {
        final category = etiquette.value['category'] ?? 'Other';
        if (!groupedEtiquettes.containsKey(category)) {
          groupedEtiquettes[category] = [];
        }
        groupedEtiquettes[category]!.add(etiquette);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Islamic Etiquettes',
          style: TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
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
      ),
      body: Column(
        children: [
          // Header section with search and info
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search Islamic etiquettes...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF009688)),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Colors.grey),
                            onPressed: () {
                              _searchController.clear();
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Info section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2F1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.psychology,
                        color: Color(0xFF009688),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Akhlaq (أخلاق) - Islamic Ethics',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF009688),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Learn proper conduct and character in Islam',
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1),
          
          // Results count
          if (_searchQuery.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Text(
                '${filteredEtiquettes.length} etiquettes found',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),
          
          // Main content
          Expanded(
            child: filteredEtiquettes.isEmpty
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
                          "No etiquettes found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Try a different search term",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                : _searchQuery.isEmpty
                    ? SingleChildScrollView(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Categories
                            for (final category in groupedEtiquettes.keys)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      category,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF009688),
                                      ),
                                    ),
                                  ),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    itemCount: groupedEtiquettes[category]!.length,
                                    itemBuilder: (context, index) {
                                      final etiquette = groupedEtiquettes[category]![index];
                                      return _buildEtiquetteCard(etiquette);
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredEtiquettes.length,
                        itemBuilder: (context, index) {
                          final etiquette = filteredEtiquettes[index];
                          return _buildEtiquetteCard(etiquette);
                        },
                      ),
          ),
        ],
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
                MaterialPageRoute(builder: (_) => const BookmarksScreen()));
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
  
  Widget _buildEtiquetteCard(MapEntry<String, Map<String, dynamic>> entry) {
    final fileName = entry.key;
    final etiquette = entry.value;
    
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HtmlViewerScreen(
                fileName: fileName,
                title: etiquette['title'],
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: etiquette['color'].withAlpha(30),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  etiquette['icon'],
                  size: 26,
                  color: etiquette['color'],
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Arabic
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            etiquette['title'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        Text(
                          etiquette['arabicTitle'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontFamily: 'fontqur',
                            color: Color(0xFF009688),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Description
                    Text(
                      etiquette['description'],
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Category badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: etiquette['color'].withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        etiquette['category'],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: etiquette['color'],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Arrow
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HtmlViewerScreen extends StatefulWidget {
  final String fileName;
  final String title;

  const HtmlViewerScreen({
    super.key,
    required this.fileName,
    required this.title,
  });

  @override
  State<HtmlViewerScreen> createState() => _HtmlViewerScreenState();
}

class _HtmlViewerScreenState extends State<HtmlViewerScreen> {
  bool _isLoading = true;
  String _htmlContent = '';
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadHtmlFile();
  }

  Future<void> _loadHtmlFile() async {
    try {
      setState(() => _isLoading = true);
      final content = await rootBundle.loadString('assets/ettiquetes/${widget.fileName}');
      
      setState(() {
        _htmlContent = content;
        _isLoading = false;
        _hasError = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = 'Error loading file: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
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
        
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF009688)),
              ),
            )
          : _hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.grey.shade400,
                        size: 80,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Unable to load content',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage,
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: _loadHtmlFile,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF009688),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    // Header with etiquette info
                    
                    
                    // Content
                    Expanded(
                      child: Card(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Html(
                            data: _htmlContent,
                            style: {
                              "body": Style(
                                fontSize: FontSize(16.0),
                                lineHeight: LineHeight(1.6),
                                color: Colors.black87,
                              ),
                              "h1, h2, h3": Style(
                                color: const Color(0xFF009688),
                                fontWeight: FontWeight.bold,
                              ),
                              "p": Style(
                                textAlign: TextAlign.justify,
                              ),
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
      
       
    );
  }
}