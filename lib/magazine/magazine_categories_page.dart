import 'package:flutter/material.dart';
import 'magazine_reader_page.dart';

class MagazineCategoriesPage extends StatefulWidget {
  const MagazineCategoriesPage({super.key});

  @override
  State<MagazineCategoriesPage> createState() => _MagazineCategoriesPageState();
}

class _MagazineCategoriesPageState extends State<MagazineCategoriesPage> {
  String _selectedCategory = 'News';

  final Map<String, List<Map<String, String>>> categorizedMagazines = {
    'News': [
      {'title': 'Forbes', 'subtitle': 'Deepest Paid CEOs', 'time': '2 hours ago'},
      {'title': 'Fortune', 'subtitle': 'Form the & B&S fire race', 'time': '5 hours ago'},
      {'title': 'The Economic Times', 'subtitle': 'Business News', 'time': '3 hours ago'},
    ],
    'Business': [
      {'title': 'Harvard Business Review', 'subtitle': 'Leadership insights', 'time': '1 hour ago'},
      {'title': 'Entrepreneur', 'subtitle': 'Startup stories', 'time': '4 hours ago'},
      {'title': 'Inc. Magazine', 'subtitle': 'Growth strategies', 'time': '6 hours ago'},
    ],
    'Sports': [
      {'title': 'Sports Illustrated', 'subtitle': 'Championship coverage', 'time': '2 hours ago'},
      {'title': 'ESPN Magazine', 'subtitle': 'Latest scores', 'time': '1 hour ago'},
      {'title': 'Runner\'s World', 'subtitle': 'Fitness tips', 'time': '5 hours ago'},
    ],
    'Lifestyle': [
      {'title': 'Complex', 'subtitle': 'Culture & trends', 'time': '3 hours ago'},
      {'title': 'GQ', 'subtitle': 'Style & grooming', 'time': '4 hours ago'},
      {'title': 'Vogue', 'subtitle': 'Fashion forward', 'time': '2 hours ago'},
    ],
    'Travel': [
      {'title': 'National Geographic', 'subtitle': 'Explore the world', 'time': '5 hours ago'},
      {'title': 'Travel + Leisure', 'subtitle': 'Best destinations', 'time': '3 hours ago'},
      {'title': 'Condé Nast Traveler', 'subtitle': 'Luxury travel', 'time': '6 hours ago'},
    ],
    'Entertainment': [
      {'title': 'Rolling Stone', 'subtitle': 'Music & culture', 'time': '2 hours ago'},
      {'title': 'Entertainment Weekly', 'subtitle': 'Latest releases', 'time': '4 hours ago'},
      {'title': 'Variety', 'subtitle': 'Hollywood news', 'time': '1 hour ago'},
    ],
    'Technology': [
      {'title': 'Wired', 'subtitle': 'Tech innovations', 'time': '3 hours ago'},
      {'title': 'MIT Technology Review', 'subtitle': 'Future tech', 'time': '5 hours ago'},
      {'title': 'TechCrunch', 'subtitle': 'Startup news', 'time': '2 hours ago'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Categories',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildCategoryTabs(),
          Expanded(
            child: _buildMagazineList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Stories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: categorizedMagazines.keys.map((category) {
                final isSelected = _selectedCategory == category;
                final icon = _getCategoryIcon(category);
                
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: Icon(
                      icon,
                      size: 18,
                      color: isSelected ? Colors.white : const Color(0xFF0066FF),
                    ),
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    backgroundColor: Colors.grey[200],
                    selectedColor: const Color(0xFF0066FF),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'News':
        return Icons.newspaper;
      case 'Business':
        return Icons.business_center;
      case 'Sports':
        return Icons.sports;
      case 'Lifestyle':
        return Icons.style;
      case 'Travel':
        return Icons.flight;
      case 'Entertainment':
        return Icons.movie;
      case 'Technology':
        return Icons.computer;
      default:
        return Icons.category;
    }
  }

  Widget _buildMagazineList() {
    final magazines = categorizedMagazines[_selectedCategory] ?? [];
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: magazines.length,
      itemBuilder: (context, index) {
        final magazine = magazines[index];
        return _buildMagazineCard(magazine);
      },
    );
  }

  Widget _buildMagazineCard(Map<String, String> magazine) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MagazineReaderPage(
              magazineTitle: magazine['title']!,
              magazineImage: 'assets/magazines/${magazine['title']!.toLowerCase().replaceAll(' ', '_')}.jpg',
              author: 'Editorial Team',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Magazine Cover
            Container(
              width: 120,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
                child: Image.asset(
                  'assets/magazines/${magazine['title']!.toLowerCase().replaceAll(' ', '_')}.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getCategoryIcon(_selectedCategory),
                          size: 40,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          magazine['title']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Magazine Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0066FF).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            _selectedCategory,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF0066FF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      magazine['title']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      magazine['subtitle']!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          magazine['time']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.bookmark_border),
                          iconSize: 20,
                          color: Colors.grey[600],
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Saved to bookmarks'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.share_outlined),
                          iconSize: 20,
                          color: Colors.grey[600],
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Share options'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
