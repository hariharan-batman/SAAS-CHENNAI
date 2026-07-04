import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bservice_state.dart';
import 'home_page.dart';
import 'services_page.dart';
import 'cart_page.dart';

class BServiceDealsPage extends StatefulWidget {
  const BServiceDealsPage({super.key});

  @override
  State<BServiceDealsPage> createState() => _BServiceDealsPageState();
}

class _BServiceDealsPageState extends State<BServiceDealsPage> {
  String selectedCategory = 'All Deals';
  int _bottomNavIndex = 2; // Deals tab

  final List<String> categories = ['All Deals', 'Finance', 'Marketing', 'Real Estate', 'Consulting', 'Software Services'];

  final List<Map<String, dynamic>> banners = [
    {'title': 'Get 30% OFF on Financial Consulting', 'color': const Color(0xFF2563EB)},
    {'title': 'Startup Package Deals', 'color': const Color(0xFF4F46E5)},
    {'title': 'Marketing Services Discount Week', 'color': const Color(0xFF3B82F6)},
  ];

  final List<BusinessService> deals = [
    BusinessService(
      id: 'd1',
      name: 'Financial Consulting',
      icon: Icons.account_balance,
      price: 7000,
      originalPrice: 10000,
      category: 'Finance',
      isDeal: true,
    ),
    BusinessService(
      id: 'd2',
      name: 'Marketing Package',
      icon: Icons.campaign,
      price: 11000,
      originalPrice: 15000,
      category: 'Marketing',
      isDeal: true,
    ),
    BusinessService(
      id: 'd3',
      name: 'Website Development',
      icon: Icons.code,
      price: 18000,
      originalPrice: 25000,
      category: 'Software Services',
      isDeal: true,
    ),
    BusinessService(
      id: 'd4',
      name: 'Legal Advice',
      icon: Icons.gavel,
      price: 4500,
      originalPrice: 6000,
      category: 'Consulting',
      isDeal: true,
    ),
  ];

  void _onNavTap(int index) {
    if (index == _bottomNavIndex) return;
    setState(() => _bottomNavIndex = index);
    if (index == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
    } else if (index == 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BServiceServicesPage()));
    } else if (index == 3) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BServiceCartPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bProvider = Provider.of<BServiceProvider>(context);
    final List<BusinessService> filteredDeals = selectedCategory == 'All Deals' ? deals : deals.where((d) => d.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: const Text('Service Deals', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        leading: const BackButton(color: Color(0xFF2563EB)),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Color(0xFF2563EB)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner Carousel
            SizedBox(
              height: 180,
              child: PageView.builder(
                itemCount: banners.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: banners[index]['color'],
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      banners[index]['title'],
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),

            // Deals Category Tabs
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 20),
              child: SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedCategory == categories[index];
                    return GestureDetector(
                      onTap: () => setState(() => selectedCategory = categories[index]),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF2563EB) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: isSelected ? const Color(0xFF2563EB) : const Color(0xFFF3F4F6)),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          categories[index],
                          style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Deals Listing
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemCount: filteredDeals.length,
                itemBuilder: (context, index) {
                  final deal = filteredDeals[index];
                  return _buildDealCard(context, deal, bProvider);
                },
              ),
            ),

            // Premium Membership Banner (Exclusive Section)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF1E3A8A)]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 32),
                      Icon(Icons.security, color: Colors.white, size: 28),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text('Premium Member Exclusive Offers', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Get an extra 10% OFF on all business services with premium membership.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  SizedBox(height: 24),
                ],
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

  Widget _buildDealCard(BuildContext context, BusinessService deal, BServiceProvider bProvider) {
    final int discountPercent = (((deal.originalPrice - deal.price) / deal.originalPrice) * 100).round();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(color: Color(0xFFE0E7FF), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                  alignment: Alignment.center,
                  child: Icon(deal.icon, color: const Color(0xFF2563EB).withOpacity(0.5), size: 48),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(10)),
                    child: Text('$discountPercent% OFF', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(deal.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('₹${deal.price.toInt()}', style: const TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(width: 6),
                    Text('₹${deal.originalPrice.toInt()}', style: const TextStyle(color: Colors.grey, fontSize: 12, decoration: TextDecoration.lineThrough)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                       bProvider.addToCart(deal);
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${deal.name} deal added to booking'), backgroundColor: const Color(0xFF2563EB)));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 0),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Book Now', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
