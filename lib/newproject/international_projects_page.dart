import 'package:flutter/material.dart';

class InternationalProjectsPage extends StatelessWidget {
  final TextEditingController searchController;

  const InternationalProjectsPage({
    super.key,
    required this.searchController,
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
              'View Latest International Projects',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildProjectCard(
              logoIcon: Icons.factory,
              logoColor: Colors.blue,
              companyName: 'L&T Engineering',
              description: 'L&T Bags Rs. 2,935 Crore Order from Qatar.',
              location: 'Qatar',
              country: '🇶🇦',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.solar_power,
              logoColor: Colors.orange,
              companyName: 'PDO Solar',
              description: 'PDO\'s new solar plant starts producing power in Oman',
              location: 'Oman',
              country: '🇴🇲',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.wind_power,
              logoColor: Colors.green,
              companyName: 'Siemens Energy',
              description: 'Siemens Energy to build offshore wind farm in Germany worth €5 billion.',
              location: 'Germany',
              country: '🇩🇪',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.location_city,
              logoColor: Colors.purple,
              companyName: 'Dubai Metro',
              description: 'Dubai Metro expansion project valued at \$3 billion.',
              location: 'United Arab Emirates',
              country: '🇦🇪',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.oil_barrel,
              logoColor: Colors.brown,
              companyName: 'Saudi Aramco',
              description: 'Saudi Aramco plans \$50 billion refinery complex.',
              location: 'Saudi Arabia',
              country: '🇸🇦',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.business,
              logoColor: Colors.teal,
              companyName: 'Singapore Port',
              description: 'Port expansion project to increase capacity by 40%.',
              location: 'Singapore',
              country: '🇸🇬',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard({
    required IconData logoIcon,
    required Color logoColor,
    required String companyName,
    required String description,
    required String location,
    required String country,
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
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: logoColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(logoIcon, color: logoColor, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        companyName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        country,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: Colors.grey[500]),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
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
