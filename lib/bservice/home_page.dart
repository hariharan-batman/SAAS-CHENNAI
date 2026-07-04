import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bservice_state.dart';
import 'service_detail_page.dart';
import 'appointments_page.dart';
import 'cart_page.dart';
import 'services_page.dart';

// REUSABLE COMPONENTS
class CompanyCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;

  const CompanyCard({super.key, required this.name, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50), // Circle for logos
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))
              ],
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final BusinessService service;
  final VoidCallback onTap;

  const ServiceCard({super.key, required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E7FF), // Soft Blue Accent
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(service.icon, color: const Color(0xFF2563EB), size: 30), // Primary Blue
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                service.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87),
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BServiceBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BServiceBottomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_rounded, 'Home', 0),
              _buildNavItem(Icons.grid_view_rounded, 'Services', 1),
              _buildNavItem(Icons.calendar_month_rounded, 'Appointments', 2),
              _buildNavItem(Icons.shopping_cart_rounded, 'Cart', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? const Color(0xFF2563EB) : Colors.black45, size: 24),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: isSelected ? const Color(0xFF2563EB) : Colors.black45, fontSize: 11, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500)),
        ],
      ),
    );
  }
}

class BServiceHomePage extends StatefulWidget {
  const BServiceHomePage({super.key});

  @override
  State<BServiceHomePage> createState() => _BServiceHomePageState();
}

class _BServiceHomePageState extends State<BServiceHomePage> {
  final TextEditingController _searchController = TextEditingController();
  int _bottomNavIndex = 0;

  final List<Map<String, dynamic>> topCompanies = [
    {'name': 'Gind', 'icon': Icons.business, 'color': const Color(0xFF2563EB)},
    {'name': 'Uda', 'icon': Icons.apartment, 'color': const Color(0xFF10B981)},
    {'name': 'BuildPro', 'icon': Icons.construction, 'color': const Color(0xFFF59E0B)},
    {'name': 'ManageX', 'icon': Icons.leaderboard, 'color': const Color(0xFF8B5CF6)},
    {'name': 'SecureTech', 'icon': Icons.security, 'color': const Color(0xFFEF4444)},
  ];

  final List<BusinessService> bgServices = [
    BusinessService(id: '1', name: 'Property Management', icon: Icons.maps_home_work, category: 'Real Estate'),
    BusinessService(id: '2', name: 'Staff Management', icon: Icons.people_alt, category: 'HR'),
    BusinessService(id: '3', name: 'Operational Management', icon: Icons.settings, category: 'Operations'),
    BusinessService(id: '4', name: 'Vehicle Management', icon: Icons.directions_car, category: 'Logistics'),
    BusinessService(id: '5', name: 'Security Management', icon: Icons.security, category: 'Security'),
    BusinessService(id: '6', name: 'System Management', icon: Icons.computer, category: 'IT'),
    BusinessService(id: '7', name: 'Hardware Management', icon: Icons.mouse, category: 'IT'),
    BusinessService(id: '8', name: 'Media Management', icon: Icons.perm_media, category: 'Media'),
    BusinessService(id: '9', name: 'Marketing Management', icon: Icons.campaign, category: 'Marketing'),
    BusinessService(id: '10', name: 'Asset Management', icon: Icons.account_balance, category: 'Finance'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == _bottomNavIndex) return;
    setState(() => _bottomNavIndex = index);
    if (index == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const BServiceServicesPage()));
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const BServiceAppointmentsPage()));
    } else if (index == 3) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const BServiceCartPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text(
          'SysInd Take Care',
          style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)
        ),
        actions: [
          TextButton(
            onPressed: () {}, 
            child: const Text('Log In', style: TextStyle(color: Color(0xFF4B5563), fontWeight: FontWeight.w600)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 4, top: 10, bottom: 10),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB), // Primary Color
                foregroundColor: Colors.white, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('Create Account', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6), // Light Grey
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 16),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            
            // Top Company Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Top Company', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: topCompanies.length,
                itemBuilder: (context, index) {
                  final company = topCompanies[index];
                  return CompanyCard(
                    name: company['name'],
                    icon: company['icon'],
                    color: company['color'],
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Available Services Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Available Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: bgServices.length,
              itemBuilder: (context, index) {
                return ServiceCard(
                  service: bgServices[index],
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => BServiceDetailPage(service: bgServices[index])));
                  },
                );
              },
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
      bottomNavigationBar: BServiceBottomNavBar(
        currentIndex: _bottomNavIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
