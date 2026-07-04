import 'package:flutter/material.dart';

class PrivateProjectsPage extends StatelessWidget {
  final TextEditingController searchController;
  final String? selectedState;

  const PrivateProjectsPage({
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
              'View latest Private Projects',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildProjectCard(
              logoIcon: Icons.business,
              logoColor: Colors.blue[800]!,
              companyName: 'JSW Steel',
              description:
                  'Plans to invest ₹2,000 crore in coking coal mine in Jharkhand',
              investment: '₹2,000 Cr',
              sector: 'Mining',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.settings_input_antenna,
              logoColor: Colors.purple,
              companyName: 'Reliance Jio',
              description:
                  'To invest ₹5,000 crore in 5G infrastructure expansion',
              investment: '₹5,000 Cr',
              sector: 'Telecom',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.water_drop,
              logoColor: Colors.blue,
              companyName: 'Adani Green Energy',
              description:
                  'Plans ₹3,500 crore solar power project in Rajasthan',
              investment: '₹3,500 Cr',
              sector: 'Renewable Energy',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.apartment,
              logoColor: Colors.deepOrange,
              companyName: 'Tata Steel',
              description:
                  'Plans ₹4,200 crore expansion in Odisha plant',
              investment: '₹4,200 Cr',
              sector: 'Steel',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.medication,
              logoColor: Colors.red,
              companyName: 'Cipla Pharma',
              description:
                  'New pharmaceutical plant with ₹1,200 crore investment',
              investment: '₹1,200 Cr',
              sector: 'Pharmaceuticals',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.computer,
              logoColor: Colors.indigo,
              companyName: 'Infosys',
              description:
                  'Opens new development center with ₹2,000 crore investment',
              investment: '₹2,000 Cr',
              sector: 'IT Services',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.local_gas_station,
              logoColor: Colors.orange,
              companyName: 'Bharat Petroleum',
              description:
                  'Plans ₹6,000 crore refinery expansion in Maharashtra',
              investment: '₹6,000 Cr',
              sector: 'Oil & Gas',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.conveyor_belt,
              logoColor: Colors.brown,
              companyName: 'Ultratech Cement',
              description:
                  'Establishes new cement plant worth ₹2,500 crore in MP',
              investment: '₹2,500 Cr',
              sector: 'Cement',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.electric_car,
              logoColor: Colors.green,
              companyName: 'Tata Motors',
              description:
                  'Invests ₹15,000 crore in EV manufacturing facility',
              investment: '₹15,000 Cr',
              sector: 'Automotive',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.shopping_bag,
              logoColor: Colors.pink,
              companyName: 'Amazon India',
              description:
                  'Opens new fulfillment center with ₹800 crore investment',
              investment: '₹800 Cr',
              sector: 'E-commerce',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.fastfood,
              logoColor: Colors.amber,
              companyName: 'ITC Foods',
              description:
                  'New food processing plant worth ₹1,100 crore',
              investment: '₹1,100 Cr',
              sector: 'Food Processing',
            ),
            const SizedBox(height: 12),
            _buildProjectCard(
              logoIcon: Icons.flight,
              logoColor: Colors.teal,
              companyName: 'IndiGo Airlines',
              description:
                  'Fleet expansion with ₹30,000 crore aircraft orders',
              investment: '₹30,000 Cr',
              sector: 'Aviation',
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
    required String investment,
    required String sector,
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          investment,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          sector,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w600,
                          ),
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
