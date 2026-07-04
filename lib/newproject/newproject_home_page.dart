import 'package:flutter/material.dart';
import 'indian_projects_page.dart';
import 'international_projects_page.dart';
import 'government_projects_page.dart';
import 'private_projects_page.dart';

class NewProjectHomePage extends StatefulWidget {
  const NewProjectHomePage({super.key});

  @override
  State<NewProjectHomePage> createState() => _NewProjectHomePageState();
}

class _NewProjectHomePageState extends State<NewProjectHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String? _selectedState;
  String? _selectedDistrict;
  int _selectedNavIndex = 0;

  final List<String> _states = [
    'Maharashtra',
    'Karnataka',
    'Tamil Nadu',
    'Gujarat',
    'Delhi',
    'Uttar Pradesh',
    'West Bengal',
    'Rajasthan',
  ];

  final List<String> _districts = [
    'Mumbai',
    'Pune',
    'Bangalore',
    'Chennai',
    'Ahmedabad',
    'Surat',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _selectedNavIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.business, color: Colors.blue[700], size: 28),
            const SizedBox(width: 8),
            const Text(
              'SysInd NewProject',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Main Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search Projects',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                      suffixIcon: Container(
                        margin: const EdgeInsets.all(8),
                        child: ElevatedButton(
                          onPressed: () {
                            // Search functionality
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                          ),
                          child: const Text(
                            'Search',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // State and District Dropdowns
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedState,
                            hint: Text(
                              'Search State',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            isExpanded: true,
                            icon: const Icon(Icons.arrow_drop_down),
                            items: _states.map((String state) {
                              return DropdownMenuItem<String>(
                                value: state,
                                child: Text(state),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedState = newValue;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedDistrict,
                            hint: Text(
                              'Search District',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            isExpanded: true,
                            icon: const Icon(Icons.arrow_drop_down),
                            items: _districts.map((String district) {
                              return DropdownMenuItem<String>(
                                value: district,
                                child: Text(district),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedDistrict = newValue;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Navigation Tabs
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              indicatorWeight: 3,
              labelStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              tabs: const [
                Tab(text: 'Home'),
                Tab(text: 'Indian'),
                Tab(text: 'International'),
                Tab(text: 'Government'),
                Tab(text: 'Private'),
              ],
            ),
          ),
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildHomeTab(),
                IndianProjectsPage(
                  searchController: _searchController,
                  selectedState: _selectedState,
                  selectedDistrict: _selectedDistrict,
                ),
                InternationalProjectsPage(
                  searchController: _searchController,
                ),
                GovernmentProjectsPage(
                  searchController: _searchController,
                  selectedState: _selectedState,
                ),
                PrivateProjectsPage(
                  searchController: _searchController,
                  selectedState: _selectedState,
                ),
              ],
            ),
          ),
        ],
      ),
      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', 0),
                _buildNavItem(Icons.public, 'Indian', 1),
                _buildNavItem(Icons.language, 'International', 2),
                _buildNavItem(Icons.account_balance, 'Government', 3),
                _buildNavItem(Icons.business, 'Private', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
        _tabController.animateTo(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.blue : Colors.grey,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.blue : Colors.grey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return Container(
      color: Colors.grey[50],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Latest Projects',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildProjectCard(
              logoIcon: Icons.wind_power,
              logoColor: Colors.orange,
              companyName: 'SJVN Green Energy',
              description:
                  'bagged 200 MW wind energy project worth Rs. 1,400 cr.',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.factory,
              logoColor: Colors.blue,
              companyName: 'L&T Bags',
              description: 'Rs. 2,935 Crore Order from Qatar.',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.solar_power,
              logoColor: Colors.orange,
              companyName: 'PDO Solar',
              description: 'PDO\'s new solar plant starts producing power in Oman',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.business,
              logoColor: Colors.blue[800]!,
              companyName: 'JSW Steel',
              description:
                  'plans to invest ₹2,000 crore in coking coal mine in Jharkhand',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.settings_input_antenna,
              logoColor: Colors.purple,
              companyName: 'Reliance Jio',
              description:
                  'to invest ₹5,000 crore in 5G infrastructure expansion',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.train,
              logoColor: Colors.green,
              companyName: 'Indian Railways',
              description:
                  'launches ₹10,000 crore high-speed rail project',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard({
    required IconData logoIcon,
    required Color logoColor,
    required String companyName,
    required String description,
  }) {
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
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: logoColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                logoIcon,
                color: logoColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    companyName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
