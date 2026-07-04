import 'package:flutter/material.dart';

class MagazineExpertPage extends StatefulWidget {
  const MagazineExpertPage({super.key});

  @override
  State<MagazineExpertPage> createState() => _MagazineExpertPageState();
}

class _MagazineExpertPageState extends State<MagazineExpertPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> experts = [
    {
      'name': 'Jayadev',
      'title': 'Author of Gitagovinda',
      'bio': 'Some best team salers team salers beam lorem ipsum team lorem',
      'image': 'assets/experts/jayadev.jpg',
      'expertise': 'Literature',
      'rating': 4.8,
    },
    {
      'name': 'Virsena',
      'title': 'Author of Navratna',
      'bio': 'Some best team salers beam lorem ipsum team lorem',
      'image': 'assets/experts/virsena.jpg',
      'expertise': 'Historical',
      'rating': 4.9,
    },
    {
      'name': 'Kalhana',
      'title': 'Author of Mudrarakshasa',
      'bio': 'Some best deve finest ent lorem ipsum team lorem',
      'image': 'assets/experts/kalhana.jpg',
      'expertise': 'Drama',
      'rating': 4.7,
    },
    {
      'name': 'Kalhana',
      'title': 'Author of Rajatarangini',
      'bio': 'Some best deve finest lorem ipsum team lorem',
      'image': 'assets/experts/kalhana2.jpg',
      'expertise': 'History',
      'rating': 4.9,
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
          'Discuss with Expert',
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
              _showFilterDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: _buildExpertGrid(),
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
          hintText: 'Search category',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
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
    final filters = ['All', 'Literature', 'Historical', 'Drama', 'History', 'Philosophy'];
    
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

  Widget _buildExpertGrid() {
    final filteredExperts = experts.where((expert) {
      final matchesSearch = expert['name']
              .toString()
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()) ||
          expert['title']
              .toString()
              .toLowerCase()
              .contains(_searchController.text.toLowerCase());
      
      final matchesFilter = _selectedFilter == 'All' || 
          expert['expertise'] == _selectedFilter;
      
      return matchesSearch && matchesFilter;
    }).toList();

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredExperts.length,
      itemBuilder: (context, index) {
        final expert = filteredExperts[index];
        return _buildExpertCard(expert);
      },
    );
  }

  Widget _buildExpertCard(Map<String, dynamic> expert) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          // Author Photo
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
              image: DecorationImage(
                image: AssetImage(expert['image']),
                fit: BoxFit.cover,
                onError: (exception, stackTrace) {},
              ),
            ),
            child: expert['image'] == null
                ? Icon(Icons.person, size: 50, color: Colors.grey[400])
                : null,
          ),
          const SizedBox(height: 12),
          // Name
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              expert['name'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 4),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              expert['title'],
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),
          // Bio
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                expert['bio'],
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          // Rating
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  expert['rating'].toString(),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Contact Button
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showContactDialog(expert);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0066FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Contact',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showContactDialog(Map<String, dynamic> expert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contact ${expert['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const Icon(Icons.question_answer, color: Color(0xFF0066FF)),
              title: const Text('Ask Question'),
              subtitle: const Text('Start a discussion'),
              onTap: () {
                Navigator.pop(context);
                _showAskQuestionDialog(expert);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat, color: Color(0xFF0066FF)),
              title: const Text('Direct Message'),
              subtitle: const Text('Send a private message'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Opening chat with ${expert['name']}...'),
                    backgroundColor: const Color(0xFF0066FF),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Color(0xFF0066FF)),
              title: const Text('Request Consultation'),
              subtitle: const Text('Book a session'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Consultation request sent to ${expert['name']}'),
                    backgroundColor: const Color(0xFF0066FF),
                  ),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showAskQuestionDialog(Map<String, dynamic> expert) {
    final questionController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ask ${expert['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Enter your question about ${expert['expertise']}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: questionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Type your question here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Question sent to ${expert['name']}!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0066FF),
            ),
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Experts'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Sort by:'),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Highest Rated'),
              leading: const Icon(Icons.star),
              onTap: () {
                Navigator.pop(context);
                // Implement sorting
              },
            ),
            ListTile(
              title: const Text('Most Popular'),
              leading: const Icon(Icons.trending_up),
              onTap: () {
                Navigator.pop(context);
                // Implement sorting
              },
            ),
            ListTile(
              title: const Text('Recently Active'),
              leading: const Icon(Icons.access_time),
              onTap: () {
                Navigator.pop(context);
                // Implement sorting
              },
            ),
          ],
        ),
      ),
    );
  }
}
