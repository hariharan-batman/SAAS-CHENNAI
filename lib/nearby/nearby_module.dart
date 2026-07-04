import 'package:flutter/material.dart';
import 'nearby_home_page.dart';
import 'purchased_page.dart';
import 'saved_page.dart';
import 'categories_page.dart';
import 'member_page.dart';
import 'promocode_page.dart';
import 'offers_page.dart';

class NearbyModule extends StatefulWidget {
  const NearbyModule({super.key});

  @override
  State<NearbyModule> createState() => _NearbyModuleState();
}

class _NearbyModuleState extends State<NearbyModule> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    NearbyHomePage(),
    PurchasedPage(),
    CategoriesPage(),
    MemberPage(),
    OffersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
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
                _buildNavItem(Icons.home, 'Home', 0),
                _buildNavItem(Icons.shopping_bag, 'Purchases', 1),
                _buildNavItem(Icons.apps, 'Categories', 2),
                _buildNavItem(Icons.card_membership, 'Member', 3),
                _buildNavItem(Icons.local_offer, 'Promocode', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF0066FF) : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? const Color(0xFF0066FF) : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
