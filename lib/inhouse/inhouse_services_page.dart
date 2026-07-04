import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'inhouse_state.dart';
import 'inhouse_company_list_page.dart';

class ServiceGridCard extends StatelessWidget {
  final InHouseCategory category;

  const ServiceGridCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final provider = Provider.of<InHouseProvider>(context, listen: false);
        Navigator.push(context, MaterialPageRoute(builder: (_) => ChangeNotifierProvider.value(
          value: provider,
           child: InHouseCompanyListPage(title: category.name),
        )));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E7FF),
                shape: BoxShape.circle,
              ),
              child: Icon(category.icon, color: const Color(0xFF2563EB), size: 32),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF111827)),
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InHouseServicesPage extends StatelessWidget {
  const InHouseServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final services = Provider.of<InHouseProvider>(context).services;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('All Services', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemCount: services.length,
              itemBuilder: (context, index) {
                return ServiceGridCard(category: services[index]);
              },
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
