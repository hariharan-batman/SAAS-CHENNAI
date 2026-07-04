import 'package:flutter/material.dart';
import 'sysindproducts_home_page.dart';
import 'developer_tools_page.dart';
import 'productivity_page.dart';
import 'marketplace_page.dart';

/// SysInd Products Module - Software marketplace and integration platform
/// 
/// This module provides a comprehensive marketplace for business tools
/// including accounting, CRM, inventory, HR, supply chain, manufacturing,
/// communication, and productivity software integrations.
class SysindProductsModule extends StatefulWidget {
  const SysindProductsModule({super.key});

  @override
  State<SysindProductsModule> createState() => _SysindProductsModuleState();
}

class _SysindProductsModuleState extends State<SysindProductsModule> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    SysIndProductsHomePage(),
    DeveloperToolsPage(),
    ProductivityToolsPage(),
    MarketplacePage(),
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
                _buildNavItem(Icons.code, 'Developer', 1),
                _buildNavItem(Icons.speed, 'Productivity', 2),
                _buildNavItem(Icons.store, 'Marketplace', 3),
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
