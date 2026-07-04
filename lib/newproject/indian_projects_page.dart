import 'package:flutter/material.dart';

class IndianProjectsPage extends StatefulWidget {
  final TextEditingController searchController;
  final String? selectedState;
  final String? selectedDistrict;

  const IndianProjectsPage({
    super.key,
    required this.searchController,
    this.selectedState,
    this.selectedDistrict,
  });

  @override
  State<IndianProjectsPage> createState() => _IndianProjectsPageState();
}

class _IndianProjectsPageState extends State<IndianProjectsPage> {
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
              'View latest Indian Projects',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildProjectCard(
              logoIcon: Icons.wind_power,
              logoColor: Colors.orange,
              companyName: 'SJVN Green Energy',
              description:
                  'bagged 200 MW wind energy project worth Rs. 1,400 cr.',
              state: 'Rajasthan',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.factory,
              logoColor: Colors.blue,
              companyName: 'L&T Bags',
              description: 'Rs. 2,935 Crore Order from Qatar.',
              state: 'Maharashtra',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.business,
              logoColor: Colors.blue[800]!,
              companyName: 'JSW Steel',
              description:
                  'plans to invest ₹2,000 crore in coking coal mine in Jharkhand',
              state: 'Jharkhand',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.settings_input_antenna,
              logoColor: Colors.purple,
              companyName: 'Reliance Jio',
              description:
                  'to invest ₹5,000 crore in 5G infrastructure expansion',
              state: 'Gujarat',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.train,
              logoColor: Colors.green,
              companyName: 'Indian Railways',
              description:
                  'launches ₹10,000 crore high-speed rail project',
              state: 'Maharashtra',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.water_drop,
              logoColor: Colors.blue,
              companyName: 'Adani Green Energy',
              description:
                  'Adani wins ₹3,500 crore solar power project in Rajasthan',
              state: 'Rajasthan',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.apartment,
              logoColor: Colors.deepOrange,
              companyName: 'Tata Steel',
              description:
                  'Plans ₹4,200 crore expansion in Odisha plant',
              state: 'Odisha',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.local_shipping,
              logoColor: Colors.teal,
              companyName: 'NHAI',
              description:
                  'National Highway expansion worth ₹8,000 crore in UP',
              state: 'Uttar Pradesh',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.medication,
              logoColor: Colors.red,
              companyName: 'Cipla Pharma',
              description:
                  'New pharmaceutical plant with ₹1,200 crore investment',
              state: 'Karnataka',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.computer,
              logoColor: Colors.indigo,
              companyName: 'Infosys',
              description:
                  'Opens new development center with ₹2,000 crore investment',
              state: 'Tamil Nadu',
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
    required String state,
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
                    companyName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        state,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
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
