import 'package:flutter/material.dart';

/// RENT Category Page
/// 
/// Allows users to browse all rental categories available on the platform.
/// Categories are displayed as cards with icons and names.
class RentCategoryPage extends StatefulWidget {
  const RentCategoryPage({super.key});

  @override
  State<RentCategoryPage> createState() => _RentCategoryPageState();
}

class _RentCategoryPageState extends State<RentCategoryPage> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedLocation;

  final List<_Category> _categories = [
    _Category('Lighting', Icons.lightbulb_outline, const Color(0xFFFFF9C4)),
    _Category('Power & Energy', Icons.bolt, const Color(0xFFFFF9C4)),
    _Category('Camera and AV Equipment', Icons.camera_alt, const Color(0xFFE3F2FD)),
    _Category('Equipment & Machinery', Icons.settings, const Color(0xFFE3F2FD)),
    _Category('Office Equipment', Icons.computer, const Color(0xFFE3F2FD)),
    _Category('House', Icons.home, const Color(0xFFE1F5FE)),
    _Category('Furniture', Icons.weekend, const Color(0xFFE8F5E9)),
    _Category('Cold Storage', Icons.ac_unit, const Color(0xFFE3F2FD)),
    _Category('Vehicle', Icons.directions_car, const Color(0xFFE1F5FE)),
    _Category('Tools', Icons.build, const Color(0xFFFFF9C4)),
    _Category('Commercial Building', Icons.business, const Color(0xFFE1F5FE)),
    _Category('Cloud Service', Icons.cloud, const Color(0xFFE3F2FD)),
    _Category('Indoor / Outdoor Plants', Icons.local_florist, const Color(0xFFE8F5E9)),
    _Category('Water Sports', Icons.pool, const Color(0xFFE1F5FE)),
    _Category('Suits and Wedding Dress', Icons.checkroom, const Color(0xFFFCE4EC)),
    _Category('Laptop', Icons.laptop_mac, const Color(0xFFE3F2FD)),
  ];

  List<_Category> _filteredCategories = [];

  @override
  void initState() {
    super.initState();
    _filteredCategories = _categories;
  }

  void _filterCategories(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCategories = _categories;
      } else {
        _filteredCategories = _categories
            .where((category) =>
                category.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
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
            Text(
              'SysInd',
              style: TextStyle(
                color: const Color(0xFF2196F3),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              'Rent INHouse',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Log In',
              style: TextStyle(color: Color(0xFF2196F3), fontSize: 14),
            ),
          ),
          const SizedBox(width: 4),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Sign Up', style: TextStyle(fontSize: 14)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Section
              _buildSearchSection(),

              const SizedBox(height: 32),

              // Categories Title
              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 24),

              // Categories Grid
              _buildCategoriesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Input
        TextField(
          controller: _searchController,
          onChanged: _filterCategories,
          decoration: InputDecoration(
            hintText: 'Search Category...',
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
            prefixIcon: const Icon(Icons.search, color: Color(0xFF2196F3)),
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

        const SizedBox(height: 16),

        // Location Options
        Row(
          children: [
            // Use Current Location
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedLocation = 'current';
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: _selectedLocation == 'current'
                        ? const Color(0xFF2196F3).withOpacity(0.1)
                        : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedLocation == 'current'
                          ? const Color(0xFF2196F3)
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.my_location,
                        size: 18,
                        color: _selectedLocation == 'current'
                            ? const Color(0xFF2196F3)
                            : Colors.grey[700],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Use my current location',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: _selectedLocation == 'current'
                              ? const Color(0xFF2196F3)
                              : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Select Location Dropdown
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButton<String>(
                  value: _selectedLocation == 'current' ? null : _selectedLocation,
                  hint: const Text(
                    'Select location',
                    style: TextStyle(fontSize: 13),
                  ),
                  icon: const Icon(Icons.keyboard_arrow_down),
                  elevation: 2,
                  isExpanded: true,
                  underline: const SizedBox(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedLocation = newValue;
                    });
                  },
                  items: <String>[
                    'Coimbatore',
                    'Chennai',
                    'Bangalore',
                    'Hyderabad',
                    'Mumbai',
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: const TextStyle(fontSize: 13)),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoriesGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: _filteredCategories.length,
      itemBuilder: (context, index) {
        final category = _filteredCategories[index];
        return _buildCategoryCard(category);
      },
    );
  }

  Widget _buildCategoryCard(_Category category) {
    return InkWell(
      onTap: () {
        // Navigate to category products page
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opening ${category.name}'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: category.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  category.icon,
                  size: 40,
                  color: const Color(0xFF2196F3),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                category.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'View Templates',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF2196F3),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward,
                      size: 12,
                      color: Color(0xFF2196F3),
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class _Category {
  final String name;
  final IconData icon;
  final Color color;

  _Category(this.name, this.icon, this.color);
}
