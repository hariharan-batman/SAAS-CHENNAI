import 'package:flutter/material.dart';
import 'magazine_reader_page.dart';

class MagazineStoriesPage extends StatefulWidget {
  const MagazineStoriesPage({super.key});

  @override
  State<MagazineStoriesPage> createState() => _MagazineStoriesPageState();
}

class _MagazineStoriesPageState extends State<MagazineStoriesPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> stories = [
    {
      'title': '108 Stories',
      'description': 'A collection of timeless wisdom and moral tales from ancient traditions',
      'count': '108 Stories',
      'category': 'Ancient',
      'image': 'assets/stories/108_stories.jpg',
      'color': Colors.purple,
      'readTime': '5-10 min each',
    },
    {
      'title': 'Ancient Stories',
      'description': 'Legendary tales passed down through generations across civilizations',
      'count': '234 Stories',
      'category': 'Ancient',
      'image': 'assets/stories/ancient.jpg',
      'color': Colors.green,
      'readTime': '8-15 min each',
    },
    {
      'title': 'Teen Age Stories',
      'description': 'Coming-of-age narratives that resonate with young adults',
      'count': '156 Stories',
      'category': 'Teen',
      'image': 'assets/stories/teen.jpg',
      'color': Colors.orange,
      'readTime': '6-12 min each',
    },
    {
      'title': 'Business Stories',
      'description': 'Entrepreneurial journeys and success stories from the business world',
      'count': '189 Stories',
      'category': 'Business',
      'image': 'assets/stories/business.jpg',
      'color': Colors.blue,
      'readTime': '10-15 min each',
    },
    {
      'title': 'Knowledge Stories',
      'description': 'Educational narratives that blend entertainment with learning',
      'count': '142 Stories',
      'category': 'Education',
      'image': 'assets/stories/knowledge.jpg',
      'color': Colors.teal,
      'readTime': '7-12 min each',
    },
    {
      'title': 'Adventure Tales',
      'description': 'Thrilling stories of exploration and discovery',
      'count': '98 Stories',
      'category': 'Adventure',
      'image': 'assets/stories/adventure.jpg',
      'color': Colors.red,
      'readTime': '12-20 min each',
    },
  ];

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
          'Stories',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.black87),
            onPressed: () {
              _showFilterBottomSheet();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: _buildStoriesGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search stories',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                    });
                  },
                )
              : null,
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onChanged: (value) {
          setState(() {});
        },
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Ancient', 'Teen', 'Business', 'Education', 'Adventure'];
    
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: filters.length,
          itemBuilder: (context, index) {
            final filter = filters[index];
            final isSelected = _selectedFilter == filter;
            
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(filter),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedFilter = filter;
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
          },
        ),
      ),
    );
  }

  Widget _buildStoriesGrid() {
    final filteredStories = stories.where((story) {
      final matchesSearch = story['title']
              .toString()
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()) ||
          story['description']
              .toString()
              .toLowerCase()
              .contains(_searchController.text.toLowerCase());
      
      final matchesFilter = _selectedFilter == 'All' || 
          story['category'] == _selectedFilter;
      
      return matchesSearch && matchesFilter;
    }).toList();

    if (filteredStories.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No stories found',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredStories.length,
      itemBuilder: (context, index) {
        final story = filteredStories[index];
        return _buildStoryCard(story);
      },
    );
  }

  Widget _buildStoryCard(Map<String, dynamic> story) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MagazineReaderPage(
              magazineTitle: story['title'],
              magazineImage: story['image'],
              author: 'Story Collection',
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Background Gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      story['color'].withOpacity(0.8),
                      story['color'],
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              // Story Image (if any)
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(story['image']),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      story['color'].withOpacity(0.6),
                      BlendMode.multiply,
                    ),
                    onError: (exception, stackTrace) {},
                  ),
                ),
              ),
              // Content Overlay
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        story['category'],
                        style: TextStyle(
                          fontSize: 11,
                          color: story['color'],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Title
                    Text(
                      story['title'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    // Count
                    Row(
                      children: [
                        const Icon(
                          Icons.article,
                          size: 14,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          story['count'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Read Time
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          story['readTime'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Read Button
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text(
                          'Read',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sort Stories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.trending_up, color: Color(0xFF0066FF)),
              title: const Text('Most Popular'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sorted by popularity')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.new_releases, color: Color(0xFF0066FF)),
              title: const Text('Newest First'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sorted by date')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.format_list_numbered, color: Color(0xFF0066FF)),
              title: const Text('Story Count'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sorted by story count')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time, color: Color(0xFF0066FF)),
              title: const Text('Reading Time'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sorted by reading time')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
