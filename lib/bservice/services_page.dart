import 'package:flutter/material.dart';
import 'bservice_state.dart';
import 'home_page.dart';
import 'service_detail_page.dart';
import 'appointments_page.dart';
import 'cart_page.dart';

class BServiceServicesPage extends StatefulWidget {
  const BServiceServicesPage({super.key});

  @override
  State<BServiceServicesPage> createState() => _BServiceServicesPageState();
}

class _BServiceServicesPageState extends State<BServiceServicesPage> {
  int _bottomNavIndex = 1;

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

  void _onNavTap(int index) {
    if (index == _bottomNavIndex) return;
    setState(() => _bottomNavIndex = index);
    if (index == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
    } else if (index == 2) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BServiceAppointmentsPage()));
    } else if (index == 3) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BServiceCartPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: const Text('All Services', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        leading: const BackButton(color: Color(0xFF2563EB)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              padding: const EdgeInsets.all(16.0),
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
