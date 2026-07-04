import 'package:flutter/material.dart';
import 'growplus_home_page.dart';
import 'business_templates_page.dart';
import 'settings_page.dart';

/// Grow+ Module - Business productivity and template platform
/// 
/// This module provides a comprehensive business toolkit library where users
/// can access ready-made templates for reports, research, financial documents,
/// supplier management, file management, and asset tracking.
class GrowPlusModule extends StatefulWidget {
  const GrowPlusModule({super.key});

  @override
  State<GrowPlusModule> createState() => _GrowPlusModuleState();
}

class _GrowPlusModuleState extends State<GrowPlusModule> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    GrowPlusHomePage(),
    BusinessTemplatesPage(),
    GrowPlusSettingsPage(),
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
                _buildNavItem(Icons.file_copy, 'Templates', 1),
                _buildNavItem(Icons.settings, 'Settings', 2),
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
