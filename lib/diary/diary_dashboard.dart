import 'package:flutter/material.dart';
import 'presales_page.dart';
import 'marketing_page.dart';
import 'costing_team_page.dart';
import 'vendor_management_page.dart';
import 'finance_management_page.dart';
import 'decision_page.dart';

class DiaryDashboard extends StatefulWidget {
  const DiaryDashboard({Key? key}) : super(key: key);

  @override
  State<DiaryDashboard> createState() => _DiaryDashboardState();
}

class _DiaryDashboardState extends State<DiaryDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('SysInd Diary', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[700],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Business Diary\nfor your Company',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Manage Sales, Supporting and Decision\nteams all in one place. Ideas won.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Sales Section
            if (_selectedIndex == 0 || _selectedIndex == -1) ...[
              _buildSectionHeader('Sales', Icons.shopping_cart),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildModuleCard(
                      'Presales',
                      'Manage customer quotes and leads',
                      Icons.receipt_long,
                      Colors.blue[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PresalesPage()),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildModuleCard(
                      'Marketing',
                      'Track campaigns and lead sources',
                      Icons.campaign,
                      Colors.blue[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MarketingPage()),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Supporting Section
            if (_selectedIndex == 1 || _selectedIndex == -1) ...[
              _buildSectionHeader('Supporting', Icons.support_agent),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildModuleCard(
                      'Costing Team',
                      'Quote status and pricing details',
                      Icons.calculate,
                      Colors.indigo[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CostingTeamPage()),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildModuleCard(
                      'Vendor Management',
                      'Manage vendor details and products',
                      Icons.store,
                      Colors.indigo[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const VendorManagementPage()),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildModuleCard(
                      'Finance',
                      'Project finance and pricing analysis',
                      Icons.attach_money,
                      Colors.indigo[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const FinanceManagementPage()),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Decision Section
            if (_selectedIndex == 2 || _selectedIndex == -1) ...[
              _buildSectionHeader('Decision', Icons.how_to_vote),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildModuleCard(
                      'Decision Maker',
                      'Approve or reject business decisions',
                      Icons.done_all,
                      Colors.teal[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DecisionPage(isDM: true)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildModuleCard(
                      'Decision Supporter',
                      'Support decision-making process',
                      Icons.support,
                      Colors.teal[600]!,
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DecisionPage(isDM: false)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.point_of_sale),
            label: 'Sales',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.support_agent),
            label: 'Supporting',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.how_to_vote),
            label: 'Decision',
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue[700], size: 24),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
