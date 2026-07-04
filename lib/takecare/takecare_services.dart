import 'package:flutter/material.dart';
import 'takecare_state.dart';
import 'takecare_home_page.dart'; // For ServiceCard
import 'takecare_service_detail.dart';

class TakeCareServicesPage extends StatelessWidget {
  const TakeCareServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TakeCareService> bgServices = TakeCareProvider().services;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('All Services', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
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
