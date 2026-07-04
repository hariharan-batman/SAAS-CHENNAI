import 'package:flutter/material.dart';

class MarketplacePage extends StatefulWidget {
  const MarketplacePage({super.key});

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  String _selectedFilter = 'All';

  final List<String> _filters = [
    'All',
    'Communication',
    'Browser tools',
    'Productivity',
    'Enterprise',
  ];

  final List<Map<String, dynamic>> _allIntegrations = const [
    {
      'name': 'Accounting Software',
      'description': 'Collaboration between designers and developers.',
      'category': 'Enterprise',
      'icon': Icons.calculate,
      'color': Color(0xFFFFA726),
      'logo': '🧮',
    },
    {
      'name': 'CRM Software',
      'description': 'Link pull requests and automate workflows.',
      'category': 'Enterprise',
      'icon': Icons.people,
      'color': Color(0xFF000000),
      'logo': '👥',
    },
    {
      'name': 'Asset Management Software',
      'description': 'Link and automate Zendesk tickets.',
      'category': 'Enterprise',
      'icon': Icons.all_inbox,
      'color': Color(0xFF00363D),
      'logo': '📊',
    },
    {
      'name': 'Sourcing & Procurement Software',
      'description': 'Plan, track, and release great software.',
      'category': 'Enterprise',
      'icon': Icons.polymer,
      'color': Color(0xFF1976D2),
      'logo': '💎',
    },
    {
      'name': 'Dropbox',
      'description': 'Everything you need for work, all in one place.',
      'category': 'Productivity',
      'icon': Icons.folder,
      'color': Color(0xFF0061FF),
      'logo': '📦',
    },
    {
      'name': 'Google Chrome',
      'description': 'Link your Google account to share bookmarks.',
      'category': 'Browser tools',
      'icon': Icons.web,
      'color': Color(0xFFDB4437),
      'logo': '🌐',
    },
    {
      'name': 'Discord',
      'description': 'Keep in touch with your customers.',
      'category': 'Communication',
      'icon': Icons.discord,
      'color': Color(0xFF5865F2),
      'logo': '💬',
    },
    {
      'name': 'Google Drive',
      'description': 'Link your Google account to share files.',
      'category': 'Productivity',
      'icon': Icons.cloud,
      'color': Color(0xFF4285F4),
      'logo': '☁️',
    },
    {
      'name': 'Slack',
      'description': 'Streamline team communication.',
      'category': 'Communication',
      'icon': Icons.chat_bubble,
      'color': Color(0xFF4A154B),
      'logo': '💼',
    },
    {
      'name': 'Trello',
      'description': 'Organize projects with boards.',
      'category': 'Productivity',
      'icon': Icons.view_kanban,
      'color': Color(0xFF0079BF),
      'logo': '📋',
    },
    {
      'name': 'Notion',
      'description': 'All-in-one workspace for notes.',
      'category': 'Productivity',
      'icon': Icons.note,
      'color': Color(0xFF000000),
      'logo': '📝',
    },
    {
      'name': 'Inventory Software',
      'description': 'Embed file previews in projects.',
      'category': 'Enterprise',
      'icon': Icons.inventory_2,
      'color': Color(0xFFEF5350),
      'logo': '📦',
    },
    {
      'name': 'Supply Chain Management',
      'description': 'Optimize and automate workflows.',
      'category': 'Enterprise',
      'icon': Icons.local_shipping,
      'color': Color(0xFFFF7043),
      'logo': '🚚',
    },
    {
      'name': 'HR Software',
      'description': 'Manage and analyse your team.',
      'category': 'Enterprise',
      'icon': Icons.badge,
      'color': Color(0xFF42A5F5),
      'logo': '👔',
    },
    {
      'name': 'Manufacturing Software',
      'description': 'Efficient manufacturing workflows.',
      'category': 'Enterprise',
      'icon': Icons.precision_manufacturing,
      'color': Color(0xFFFF6B6B),
      'logo': '🏭',
    },
  ];

  List<Map<String, dynamic>> get _filteredIntegrations {
    if (_selectedFilter == 'All') {
      return _allIntegrations;
    }
    return _allIntegrations
        .where((integration) => integration['category'] == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Marketplace',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Browse all available integrations across all categories',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _filters.map((filter) {
                          final isSelected = filter == _selectedFilter;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(filter),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedFilter = filter;
                                });
                              },
                              backgroundColor: Colors.white,
                              selectedColor: const Color(0xFF1976D2),
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Integration Count
                    Text(
                      '${_filteredIntegrations.length} integrations',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tools Grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: _filteredIntegrations.length,
                      itemBuilder: (context, index) {
                        final tool = _filteredIntegrations[index];
                        return _buildToolCard(tool);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              const Text(
                'SysInd',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1976D2),
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'NewProducts',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text('Log in'),
              ),
              const SizedBox(width: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Sign Up'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Products',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFFF5F7FA),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFBBDEFB),
                  foregroundColor: const Color(0xFF1976D2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                child: const Text('Search'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard(Map<String, dynamic> tool) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: tool['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      tool['logo'],
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tool['category'],
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF1976D2),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              tool['name'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              tool['description'],
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Row(
              children: [
                const Text(
                  'View integration',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1976D2),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Color(0xFF1976D2),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', false),
              _buildNavItem(Icons.code, 'Developer', false),
              _buildNavItem(Icons.work, 'Communication', false),
              _buildNavItem(Icons.speed, 'Productivity', false),
              _buildNavItem(Icons.store, 'Marketplace', true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF1976D2) : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? const Color(0xFF1976D2) : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
