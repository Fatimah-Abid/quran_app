import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';
import 'bookmark.dart';


class SupplicationsListScreen extends StatefulWidget {
  const SupplicationsListScreen({super.key});

  @override
  State<SupplicationsListScreen> createState() => _SupplicationsListScreenState();
}

class _SupplicationsListScreenState extends State<SupplicationsListScreen> {
  int _currentIndex = 0; // For bottom navigation
  String _searchQuery = '';
  TextEditingController _searchController = TextEditingController();

  final Map<String, Map<String, dynamic>> supplicationCategories = {
    'Ease Supplication.html': {
      'title': 'Ease and Relief',
      'arabicTitle': 'دعاء التيسير',
      'description': 'Supplications for ease in difficulties and relief from hardships',
      'icon': Icons.healing,
      'color': Colors.teal,
      'count': '12 supplications',
    },
    'Faith Supplication.html': {
      'title': 'Faith and Guidance',
      'arabicTitle': 'دعاء الإيمان',
      'description': 'Prayers to strengthen faith and seek divine guidance',
      'icon': Icons.favorite,
      'color': Colors.teal,
      'count': '15 supplications',
    },
    'Family Supplications.html': {
      'title': 'Family and  Relationships',
      'arabicTitle': 'دعاء الأسرة',
      'description': 'Blessings for family, parents, and loved ones',
      'icon': Icons.family_restroom,
      'color': Colors.teal,
      'count': '18 supplications',
    },
    'Forgiveness Supplications.html': {
      'title': 'Forgiveness and Repentance',
      'arabicTitle': 'دعاء الاستغفار',
      'description': 'Seeking Allah\'s forgiveness and mercy',
      'icon': Icons.sentiment_very_satisfied,
      'color': Colors.teal,
      'count': '20 supplications',
    },
    'Prophets Supplications.html': {
      'title': 'Prophetic Prayers',
      'arabicTitle': 'دعاء الأنبياء',
      'description': 'Supplications from the noble Prophets',
      'icon': Icons.star,
      'color': Colors.teal,
      'count': '25 supplications',
    },
    'Rabbana Supplications.html': {
      'title': 'Rabbana Prayers',
      'arabicTitle': 'دعاء ربنا',
      'description': 'Beautiful "Our Lord" supplications from the Quran',
      'icon': Icons.auto_awesome,
      'color': Colors.teal,
      'count': '40 supplications',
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

  // Get filtered supplications based on search query
  List<MapEntry<String, Map<String, dynamic>>> getFilteredSupplications() {
    if (_searchQuery.isEmpty) {
      return supplicationCategories.entries.toList();
    }
    
    return supplicationCategories.entries.where((entry) {
      final supplication = entry.value;
      return supplication['title'].toString().toLowerCase().contains(_searchQuery) ||
             supplication['description'].toString().toLowerCase().contains(_searchQuery) ||
             supplication['arabicTitle'].toString().toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredSupplications = getFilteredSupplications();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Islamic    Supplications',
          style: TextStyle(
            fontFamily: 'mushaf',
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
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
                    hintText: 'Search supplications...',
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
                        Icons.info_outline,
                        color: Color(0xFF009688),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Du\'a (Supplication)',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF009688),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Collection of authentic Islamic prayers and supplications',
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
                '${filteredSupplications.length} categories found',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),
          
          // Main content
          Expanded(
            child: filteredSupplications.isEmpty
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
                          "No supplications found",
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
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredSupplications.length,
                    itemBuilder: (context, index) {
                      final entry = filteredSupplications[index];
                      return _buildSupplicationCard(entry);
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
  
  Widget _buildSupplicationCard(MapEntry<String, Map<String, dynamic>> entry) {
    final fileName = entry.key;
    final supplication = entry.value;
    
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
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
                title: supplication['title'],
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: supplication['color'].withAlpha(30),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  supplication['icon'],
                  size: 30,
                  color: supplication['color'],
                ),
              ),
              
              const SizedBox(width: 20),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            supplication['title'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: supplication['color'].withAlpha(26),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            supplication['count'],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: supplication['color'],
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 6),
                    
                    // Arabic title
                    Text(
                      supplication['arabicTitle'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: 'fontqur',
                        color: Color(0xFF009688),
                      ),
                      textAlign: TextAlign.right,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Description
                    Text(
                      supplication['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Read button
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: supplication['color'].withAlpha(26),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.menu_book,
                            size: 16,
                            color: supplication['color'],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Read Supplications',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: supplication['color'],
                            ),
                          ),
                        ],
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
      final content = await rootBundle.loadString('assets/supplications/${widget.fileName}');
      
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
                    // Header with supplication info
                    
                    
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