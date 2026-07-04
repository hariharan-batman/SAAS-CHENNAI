import 'package:flutter/material.dart';

class GovernmentProjectsPage extends StatelessWidget {
  final TextEditingController searchController;
  final String? selectedState;

  const GovernmentProjectsPage({
    super.key,
    required this.searchController,
    this.selectedState,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[50],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'View latest Government Projects',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildProjectCard(
              logoIcon: Icons.train,
              logoColor: Colors.orange,
              department: 'Indian Railways',
              projectName: 'High-Speed Rail Corridor',
              description:
                  'Mumbai-Ahmedabad bullet train project worth ₹1,10,000 crore',
              budget: '₹1,10,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.water_drop,
              logoColor: Colors.blue,
              department: 'Jal Shakti Ministry',
              projectName: 'Jal Jeevan Mission',
              description:
                  'Providing tap water connection to every rural household',
              budget: '₹3,60,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.local_shipping,
              logoColor: Colors.green,
              department: 'NHAI',
              projectName: 'Bharatmala Pariyojana',
              description:
                  'Development of national highway network across India',
              budget: '₹5,35,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.airport_shuttle,
              logoColor: Colors.indigo,
              department: 'MoCA',
              projectName: 'UDAN Scheme',
              description:
                  'Regional airport development and connectivity enhancement',
              budget: '₹4,500 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.solar_power,
              logoColor: Colors.amber,
              department: 'MNRE',
              projectName: 'Solar Parks',
              description:
                  'Setting up 50 solar parks with 40 GW capacity',
              budget: '₹81,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.account_balance,
              logoColor: Colors.red,
              department: 'Smart Cities Mission',
              projectName: 'Smart Cities Development',
              description:
                  '100 smart cities across India with modern infrastructure',
              budget: '₹48,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.home_work,
              logoColor: Colors.teal,
              department: 'PMAY',
              projectName: 'Housing for All',
              description:
                  'Affordable housing scheme for economically weaker sections',
              budget: '₹1,30,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.directions_subway,
              logoColor: Colors.purple,
              department: 'Delhi Metro',
              projectName: 'Metro Phase IV',
              description:
                  'Extension of Delhi Metro with 3 new corridors',
              budget: '₹60,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.factory,
              logoColor: Colors.brown,
              department: 'DPIIT',
              projectName: 'Industrial Corridors',
              description:
                  'Development of 11 industrial corridors across India',
              budget: '₹2,00,000 Cr',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.router,
              logoColor: Colors.deepOrange,
              department: 'DoT',
              projectName: 'BharatNet',
              description:
                  'Optical fiber connectivity to all gram panchayats',
              budget: '₹42,000 Cr',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard({
    required IconData logoIcon,
    required Color logoColor,
    required String department,
    required String projectName,
    required String description,
    required String budget,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: logoColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                logoIcon,
                color: logoColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    department,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    projectName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      budget,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
