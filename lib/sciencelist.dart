import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/bookmark.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';


class ScienceListScreen extends StatefulWidget {
  const ScienceListScreen({super.key});

  @override
  State<ScienceListScreen> createState() => _ScienceListScreenState();
}

class _ScienceListScreenState extends State<ScienceListScreen> {
  int _currentIndex = 0; // For bottom navigation
  String _searchQuery = '';
  TextEditingController _searchController = TextEditingController();

  final Map<String, Map<String, dynamic>> scienceTopics = {
    'astronomy.html': {
      'title': 'Astronomy',
      'description': 'The study of celestial objects and phenomena in the universe',
      'icon': Icons.star,
      'color': Colors.teal,
      'category': 'Physical Sciences',
    },
    'physics.html': {
      'title': 'Physics',
      'description': 'The fundamental science of matter and energy',
      'icon': Icons.science,
      'color': Colors.teal,
      'category': 'Physical Sciences',
    },
    'biology.html': {
      'title': 'Biology',
      'description': 'The study of living organisms and life processes',
      'icon': Icons.biotech,
      'color': Colors.teal,
      'category': 'Life Sciences',
    },
    'botany.html': {
      'title': 'Botany',
      'description': 'The scientific study of plants and plant life',
      'icon': Icons.local_florist,
      'color': Colors.teal,
      'category': 'Life Sciences',
    },
    'geology.html': {
      'title': 'Geology',
      'description': 'The study of Earth\'s structure and composition',
      'icon': Icons.landscape,
      'color': Colors.teal,
      'category': 'Earth Sciences',
    },
    'general.html': {
      'title': 'General Science',
      'description': 'Fundamental scientific principles and concepts',
      'icon': Icons.school,
      'color': Colors.teal,
      'category': 'General',
    },
    'medicine.html': {
      'title': 'Medicine',
      'description': 'The science of diagnosing and treating diseases',
      'icon': Icons.medical_services,
      'color': Colors.teal,
      'category': 'Medical Sciences',
    },
    'geography.html': {
      'title': 'Geography',
      'description': 'The study of Earth\'s features and human activity',
      'icon': Icons.public,
      'color': Colors.teal,
      'category': 'Earth Sciences',
    },
    'zoology.html': {
      'title': 'Zoology',
      'description': 'The scientific study of animals and animal behavior',
      'icon': Icons.pets,
      'color': Colors.teal,
      'category': 'Life Sciences',
    },
    'embryology.html': {
      'title': 'Embryology',
      'description': 'The study of embryos and their development',
      'icon': Icons.child_care,
      'color': Colors.teal,
      'category': 'Medical Sciences',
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

  // Get filtered topics based on search query
  List<MapEntry<String, Map<String, dynamic>>> getFilteredTopics() {
    if (_searchQuery.isEmpty) {
      return scienceTopics.entries.toList();
    }
    
    return scienceTopics.entries.where((entry) {
      final topic = entry.value;
      return topic['title'].toString().toLowerCase().contains(_searchQuery) ||
             topic['description'].toString().toLowerCase().contains(_searchQuery) ||
             topic['category'].toString().toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Get filtered topics
    final List<MapEntry<String, Map<String, dynamic>>> filteredTopics = getFilteredTopics();
    
    // Group topics by category if not searching
    final Map<String, List<MapEntry<String, Map<String, dynamic>>>> groupedTopics = {};
    
    if (_searchQuery.isEmpty) {
      for (var topic in filteredTopics) {
        final category = topic.value['category'] ?? 'Other';
        if (!groupedTopics.containsKey(category)) {
          groupedTopics[category] = [];
        }
        groupedTopics[category]!.add(topic);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Science  in  Islam',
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
          // Header section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search science topics...',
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
                
                const SizedBox(height: 12),
                
                // Description
                Row(
                  children: [
                    const Icon(Icons.info_outline, size: 16, color: Color(0xFF009688)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Explore scientific knowledge mentioned in the Quran',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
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
              color: Colors.white,
              child: Text(
                '${filteredTopics.length} topics found',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),
          
          // Main Content
          Expanded(
            child: _searchQuery.isEmpty
                ? SingleChildScrollView(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Categories
                        for (final category in groupedTopics.keys)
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
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.85,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                ),
                                itemCount: groupedTopics[category]!.length,
                                itemBuilder: (context, index) {
                                  final topic = groupedTopics[category]![index];
                                  return _buildTopicCard(topic);
                                },
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: filteredTopics.length,
                    itemBuilder: (context, index) {
                      final topic = filteredTopics[index];
                      return _buildTopicCard(topic);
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
                MaterialPageRoute(builder: (_) => const SettingsScreen
                ()));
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
  
  Widget _buildTopicCard(MapEntry<String, Map<String, dynamic>> topic) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HtmlViewerScreen(
                fileName: topic.key,
                title: topic.value['title'],
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon container
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: topic.value['color'].withAlpha(30),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  topic.value['icon'],
                  size: 30,
                  color: topic.value['color'],
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Title
              Text(
                topic.value['title'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 8),
              
              // Description
              Text(
                topic.value['description'],
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 12),
              
              // Read button
              Container(
                width: double.infinity,
                height: 32,
                decoration: BoxDecoration(
                  color: topic.value['color'].withAlpha(26),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    'Read Article',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: topic.value['color'],
                    ),
                  ),
                ),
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
      final content = await rootBundle.loadString('assets/science/${widget.fileName}');
      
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
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _loadHtmlFile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF009688),
                        ),
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                )
              : Card(
                  margin: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Html(
                      data: _htmlContent,
                      style: {
                        "body": Style(
                          fontSize: FontSize(16.0),
                          lineHeight: LineHeight(1.6),
                        ),
                        "h1, h2, h3": Style(
                          color: const Color(0xFF009688),
                        ),
                      },
                    ),
                  ),
                ),
    );
  }
}