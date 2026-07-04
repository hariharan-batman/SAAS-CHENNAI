import 'package:flutter/material.dart';
import 'tender_registration_page.dart';
import 'tender_process_page.dart';
import 'tender_profile_page.dart';
import 'tender_settings_page.dart';

class TenderDashboard extends StatefulWidget {
  const TenderDashboard({super.key});

  @override
  State<TenderDashboard> createState() => _TenderDashboardState();
}

class _TenderDashboardState extends State<TenderDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedBottomNavIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _savedTenders = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleBookmark(Map<String, dynamic> tender) {
    setState(() {
      if (_savedTenders.any((t) => t['title'] == tender['title'])) {
        _savedTenders.removeWhere((t) => t['title'] == tender['title']);
      } else {
        _savedTenders.add(tender);
      }
    });
  }

  bool _isBookmarked(Map<String, dynamic> tender) {
    return _savedTenders.any((t) => t['title'] == tender['title']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            'assets/logo.png',
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.business,
              color: Color(0xFF2F80ED),
              size: 28,
            ),
          ),
        ),
        title: const Text(
          'SysInd Tender',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
          ),
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAISupportDialog();
        },
        backgroundColor: const Color(0xFF2F80ED),
        icon: const Icon(Icons.smart_toy, color: Colors.white),
        label: const Text(
          'AI Support',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar Section
          _buildSearchSection(),

          // Category Tabs
          _buildCategoryTabs(),

          // Tender List Sections
          _buildTopPicksSection(),

          const SizedBox(height: 24),

          _buildMatchedTendersSection(),

          const SizedBox(height: 80), // Space for FAB
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search Tender',
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2F80ED),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Search',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: const Color(0xFF2F80ED),
        unselectedLabelColor: Colors.grey,
        indicatorColor: const Color(0xFF2F80ED),
        indicatorWeight: 3,
        labelStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
          Tab(text: 'For You'),
          Tab(text: 'Government'),
          Tab(text: 'Private'),
          Tab(text: 'Export'),
        ],
      ),
    );
  }

  Widget _buildTopPicksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Text(
            'Top Picks',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        _buildTenderList([
          {
            'title': 'Bangalore Tenders',
            'value': 'INR 10,000 Cr',
            'deadline': '04 Feb 2025',
            'daysLeft': 10,
            'location': 'Karnataka',
          },
          {
            'title': 'Androle Tenders',
            'value': 'INR 22,000 Cr',
            'deadline': '15 Mar 2025',
            'daysLeft': 30,
            'location': 'Sunrise Process',
          },
        ]),
      ],
    );
  }

  Widget _buildMatchedTendersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            'Matched Tenders',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        _buildTenderList([
          {
            'title': 'Replicheit',
            'value': 'INR 5,000 Cr',
            'deadline': '28 Feb 2025',
            'daysLeft': 15,
            'location': 'Multiple States',
          },
          {
            'title': 'Delhi Infrastructure',
            'value': 'INR 15,000 Cr',
            'deadline': '10 Apr 2025',
            'daysLeft': 45,
            'location': 'Delhi NCR',
          },
        ]),
      ],
    );
  }

  Widget _buildTenderList(List<Map<String, dynamic>> tenders) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: tenders.length,
      itemBuilder: (context, index) {
        return _buildTenderCard(tenders[index]);
      },
    );
  }

  Widget _buildTenderCard(Map<String, dynamic> tender) {
    final isBookmarked = _isBookmarked(tender);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    tender['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: isBookmarked
                        ? const Color(0xFF2F80ED)
                        : Colors.grey,
                  ),
                  onPressed: () => _toggleBookmark(tender),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Biz value: ${tender['value']}',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tender['location'],
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bid Before',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      tender['deadline'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2F80ED).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${tender['daysLeft']} Days',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2F80ED),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedBottomNavIndex,
      onTap: (index) {
        setState(() {
          _selectedBottomNavIndex = index;
        });
        _navigateToPage(index);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF2F80ED),
      unselectedItemColor: Colors.grey,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.article),
          label: 'Tenders',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.edit_document),
          label: 'Registration',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.timeline),
          label: 'Process',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz),
          label: 'More',
        ),
      ],
    );
  }

  void _navigateToPage(int index) {
    if (index == 0) return; // Already on Tenders page

    Widget page;
    switch (index) {
      case 1:
        page = TenderRegistrationPage(
            onNavigate: (idx) => _handleNavigation(idx));
        break;
      case 2:
        page = TenderProcessPage(onNavigate: (idx) => _handleNavigation(idx));
        break;
      case 3:
        page = TenderProfilePage(onNavigate: (idx) => _handleNavigation(idx));
        break;
      case 4:
        page = TenderSettingsPage(
          onNavigate: (idx) => _handleNavigation(idx),
          savedTenders: _savedTenders,
        );
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    ).then((_) {
      setState(() {
        _selectedBottomNavIndex = 0;
      });
    });
  }

  void _handleNavigation(int index) {
    Navigator.pop(context);
    setState(() {
      _selectedBottomNavIndex = index;
    });
    _navigateToPage(index);
  }

  void _showAISupportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.smart_toy, color: Color(0xFF2F80ED)),
            SizedBox(width: 8),
            Text('AI Support'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chat with AI Bot',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Get assistance anytime with tender registration, process guidance, and document preparation.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Type your question...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
              maxLines: 3,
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
                const SnackBar(
                  content: Text('AI Support feature coming soon!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2F80ED),
            ),
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }
}
