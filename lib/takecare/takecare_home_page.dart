import 'package:flutter/material.dart';
import 'takecare_state.dart';
import 'takecare_service_detail.dart';

class HospitalCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;

  const HospitalCard({super.key, required this.name, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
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
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final TakeCareService service;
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
                color: const Color(0xFFE0E7FF), // Soft Blue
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

class TakeCareHomePage extends StatelessWidget {
  final VoidCallback onNavigateToServices;

  TakeCareHomePage({super.key, required this.onNavigateToServices});

  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> topHospitals = [
    {'name': 'Apollo Clinic', 'icon': Icons.local_hospital, 'color': const Color(0xFF2563EB)},
    {'name': 'City Care Hospital', 'icon': Icons.business, 'color': const Color(0xFF10B981)},
    {'name': 'HealthPlus', 'icon': Icons.healing, 'color': const Color(0xFFF59E0B)},
    {'name': 'MediLife', 'icon': Icons.medical_services, 'color': const Color(0xFF8B5CF6)},
  ];

  @override
  Widget build(BuildContext context) {
    final List<TakeCareService> bgServices = TakeCareProvider().services.take(6).toList();

    return Scaffold(
      backgroundColor: Colors.white,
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
                    hintText: 'Search doctors, services, hospitals',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            
            // Top Hospitals Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Top Hospitals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: topHospitals.length,
                itemBuilder: (context, index) {
                  final hospital = topHospitals[index];
                  return HospitalCard(
                    name: hospital['name'],
                    icon: hospital['icon'],
                    color: hospital['color'],
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Available Services Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Available Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                  TextButton(
                    onPressed: onNavigateToServices,
                    child: const Text('See All', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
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
                    Navigator.push(context, MaterialPageRoute(builder: (_) => TakeCareServiceDetailPage(service: bgServices[index])));
                  },
                );
              },
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
