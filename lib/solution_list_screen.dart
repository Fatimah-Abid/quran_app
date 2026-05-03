import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/setting.dart';
import 'package:quran_app/sign_up.dart';
// Import screens for navigation
import 'home_screen.dart';
import 'bookmark.dart';


class SolutionsListScreen extends StatefulWidget {
  const SolutionsListScreen({super.key});

  @override
  State<SolutionsListScreen> createState() => _SolutionsListScreenState();
}

class _SolutionsListScreenState extends State<SolutionsListScreen> {
  int _currentIndex = 0; // For bottom navigation
  String _searchQuery = '';
  TextEditingController _searchController = TextEditingController();

  final Map<String, Map<String, dynamic>> solutionCategories = {
    'Blood pressure -Lost - Difficulty.html': {
      'title': 'Health  and  Medical  Issues',
      'subtitle': 'Blood Pressure, Lost Items, Difficulties',
      'description': 'Quranic solutions for health problems and daily challenges',
      'icon': Icons.healing,
      'color': Colors.teal,
      'category': 'Health & Wellness',
    },
    'Protection from Satan - Marks on body - Kidney Stone - Chest Pain - Displeased People.html': {
      'title': 'Protection  and  Pain  Relief',
      'subtitle': 'Spiritual Protection, Physical Pain',
      'description': 'Seek Allah\'s protection from evil and relief from pain',
      'icon': Icons.shield,
      'color': Colors.teal,
      'category': 'Protection',
    },
    'Delivery of child.html': {
      'title': 'Safe  Childbirth',
      'subtitle': 'Easy Delivery, Mother & Child Safety',
      'description': 'Prayers for safe and easy delivery of children',
      'icon': Icons.child_care,
      'color': Colors.teal,
      'category': 'Family',
    },
    'Health.html': {
      'title': 'General  Health',
      'subtitle': 'Physical and Mental Wellbeing',
      'description': 'Comprehensive health solutions from the Quran',
      'icon': Icons.favorite,
      'color': Colors.teal,
      'category': 'Health & Wellness',
    },
    'Wealth.html': {
      'title': 'Financial  Prosperity',
      'subtitle': 'Wealth, Business Success, Rizq',
      'description': 'Quranic guidance for financial stability and success',
      'icon': Icons.account_balance_wallet,
      'color': Colors.teal,
      'category': 'Prosperity',
    },
    'Increase in Breast Milk.html': {
      'title': 'Nursing  Mothers',
      'subtitle': 'Increase Breast Milk Production',
      'description': 'Special prayers for nursing mothers',
      'icon': Icons.baby_changing_station,
      'color': Colors.teal,
      'category': 'Family',
    },
    'No hope of Children being born - Unlawful Relationship.html': {
      'title': 'Family  Issues',
      'subtitle': 'Fertility, Relationship Problems',
      'description': 'Solutions for family and relationship challenges',
      'icon': Icons.family_restroom,
      'color': Colors.teal,
      'category': 'Family',
    },
    'Poisonous animal.html': {
      'title': 'Animal  Bites  and  Poison',
      'subtitle': 'Protection from Harmful Animals',
      'description': 'Emergency prayers for poisonous animal encounters',
      'icon': Icons.pest_control,
      'color': Colors.teal,
      'category': 'Protection',
    },
    'Love between two people.html': {
      'title': 'Love  and  Relationships',
      'subtitle': 'Marriage, Love, Harmony',
      'description': 'Prayers for love, marriage, and relationship harmony',
      'icon': Icons.favorite_border,
      'color': Colors.teal,
      'category': 'Relationships',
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

  // Get filtered solutions based on search query
  List<MapEntry<String, Map<String, dynamic>>> getFilteredSolutions() {
    if (_searchQuery.isEmpty) {
      return solutionCategories.entries.toList();
    }
    
    return solutionCategories.entries.where((entry) {
      final solution = entry.value;
      return solution['title'].toString().toLowerCase().contains(_searchQuery) ||
             solution['subtitle'].toString().toLowerCase().contains(_searchQuery) ||
             solution['description'].toString().toLowerCase().contains(_searchQuery) ||
             solution['category'].toString().toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredSolutions = getFilteredSolutions();
    
    // Group solutions by category if not searching
    final Map<String, List<MapEntry<String, Map<String, dynamic>>>> groupedSolutions = {};
    
    if (_searchQuery.isEmpty) {
      for (var solution in filteredSolutions) {
        final category = solution.value['category'] ?? 'Other';
        if (!groupedSolutions.containsKey(category)) {
          groupedSolutions[category] = [];
        }
        groupedSolutions[category]!.add(solution);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Quranic   Solutions',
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
                    hintText: 'Search for solutions...',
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
                        Icons.menu_book,
                        color: Color(0xFF009688),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Quranic Healing & Solutions',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF009688),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Islamic remedies and prayers for life\'s challenges',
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
                '${filteredSolutions.length} solutions found',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),
          
          // Main content
          Expanded(
            child: filteredSolutions.isEmpty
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
                          "No solutions found",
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
                            for (final category in groupedSolutions.keys)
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
                                    itemCount: groupedSolutions[category]!.length,
                                    itemBuilder: (context, index) {
                                      final solution = groupedSolutions[category]![index];
                                      return _buildSolutionCard(solution);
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
                        itemCount: filteredSolutions.length,
                        itemBuilder: (context, index) {
                          final solution = filteredSolutions[index];
                          return _buildSolutionCard(solution);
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
  
  Widget _buildSolutionCard(MapEntry<String, Map<String, dynamic>> entry) {
    final fileName = entry.key;
    final solution = entry.value;
    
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
                title: solution['title'],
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
                  color: solution['color'].withAlpha(30),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  solution['icon'],
                  size: 26,
                  color: solution['color'],
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      solution['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    
                    const SizedBox(height: 4),
                    
                    // Subtitle
                    Text(
                      solution['subtitle'],
                      style: TextStyle(
                        fontSize: 13,
                        color: solution['color'],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    
                    const SizedBox(height: 6),
                    
                    // Description
                    Text(
                      solution['description'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              
              // Arrow and category badge
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: solution['color'].withAlpha(26),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      solution['category'],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: solution['color'],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey.shade400,
                  ),
                ],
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
      final content = await rootBundle.loadString('assets/solutions/${widget.fileName}');
      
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
                    // Header with solution info
                  
                    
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