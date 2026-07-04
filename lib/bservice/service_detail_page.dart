import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bservice_state.dart';
import 'home_page.dart'; // To reuse BServiceBottomNavBar
import 'deals_page.dart';
import 'cart_page.dart';

// REUSABLE COMPONENTS
class SubServiceTile extends StatelessWidget {
  final String title;
  final IconData icon;

  const SubServiceTile({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5), // Secondary: Light Grey
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E7FF), // Accent: Soft Blue
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF2563EB), size: 24), // Primary: Blue
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black45, size: 16),
        onTap: () {}, // Future action
      ),
    );
  }
}

class RelatedServiceCard extends StatelessWidget {
  final String name;
  final IconData icon;

  const RelatedServiceCard({super.key, required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.symmetric(horizontal: 8),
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
          Icon(icon, color: const Color(0xFF2563EB), size: 36), // Primary Blue
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class BServiceDetailPage extends StatefulWidget {
  final BusinessService service;
  const BServiceDetailPage({super.key, required this.service});

  @override
  State<BServiceDetailPage> createState() => _BServiceDetailPageState();
}

class _BServiceDetailPageState extends State<BServiceDetailPage> {
  final TextEditingController _searchController = TextEditingController();
  int _bottomNavIndex = 1; // Services tab

  final List<Map<String, dynamic>> subServices = [
    {'title': 'Property Inspection', 'icon': Icons.search_rounded},
    {'title': 'Tenant Management', 'icon': Icons.people_outline},
    {'title': 'Rent Collection', 'icon': Icons.attach_money},
    {'title': 'Maintenance Requests', 'icon': Icons.build_circle_outlined},
  ];

  final List<Map<String, dynamic>> relatedServices = [
    {'name': 'Security Management', 'icon': Icons.security},
    {'name': 'Asset Management', 'icon': Icons.account_balance},
    {'name': 'Facility Management', 'icon': Icons.business},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == _bottomNavIndex) return;
    setState(() => _bottomNavIndex = index);
    if (index == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const BServiceDealsPage()));
    } else if (index == 3) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const BServiceCartPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF2563EB)),
        titleSpacing: 0,
        title: const Text(
          'SysInd Take Care',
          style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20),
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
                backgroundColor: const Color(0xFF2563EB), 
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
                  color: const Color(0xFFF3F4F6), // Secondary: Light Grey
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search company / service',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 16),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            
            // Service Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                widget.service.name,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF111827)),
              ),
            ),
            
            const SizedBox(height: 16),

            // Banner / Illustration
            Container(
              height: 180,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFFE0E7FF),
                image: const DecorationImage(
                  // Use a generic relevant image placeholder for banner
                  image: NetworkImage('https://images.unsplash.com/photo-1497366216548-37526070297c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1200&q=80'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                ]
              ),
            ),

            const SizedBox(height: 24),

            // Sub-Services List
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Sub-Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: subServices.length,
              itemBuilder: (context, index) {
                return SubServiceTile(
                  title: subServices[index]['title'],
                  icon: subServices[index]['icon'],
                );
              },
            ),

            const SizedBox(height: 24),

            // Related Services Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Related Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            
            SizedBox(
              height: 120,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                scrollDirection: Axis.horizontal,
                itemCount: relatedServices.length,
                itemBuilder: (context, index) {
                  return RelatedServiceCard(
                    name: relatedServices[index]['name'],
                    icon: relatedServices[index]['icon'],
                  );
                },
              ),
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
