import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ecommerce_state.dart';
import 'cart_page.dart';

class DealsPage extends StatefulWidget {
  const DealsPage({super.key});

  @override
  State<DealsPage> createState() => _DealsPageState();
}

class _DealsPageState extends State<DealsPage> {
  String selectedCategory = 'All Deals';
  final List<String> categories = [
    'All Deals',
    'Electronics Deals',
    'Fashion Deals',
    'Grocery Deals',
    'Bulk Deals',
    'Membership Deals'
  ];

  final List<Map<String, dynamic>> banners = [
    {'title': 'Mega Sale – Up to 60% OFF', 'color': Colors.blue},
    {'title': 'Distributor Exclusive Deals', 'color': Colors.orangeAccent},
    {'title': 'Festive Offers on Electronics', 'color': Colors.indigo},
  ];

  final List<EcommerceProduct> products = [
    EcommerceProduct(
      id: '1',
      name: 'Smart Watch',
      image: '⌚',
      originalPrice: 4999,
      discountedPrice: 2999,
      discountPercentage: 40,
      category: 'Electronics Deals',
    ),
    EcommerceProduct(
      id: '2',
      name: 'Office Chair',
      image: '🪑',
      originalPrice: 7000,
      discountedPrice: 5250,
      discountPercentage: 25,
      category: 'Bulk Deals',
    ),
    EcommerceProduct(
      id: '3',
      name: 'Bulk T-Shirts Pack',
      image: '👕',
      originalPrice: 5000,
      discountedPrice: 3800,
      discountPercentage: 24,
      category: 'Bulk Deals',
    ),
    EcommerceProduct(
      id: '4',
      name: 'Noise Cancellation Headset',
      image: '🎧',
      originalPrice: 12000,
      discountedPrice: 8500,
      discountPercentage: 29,
      category: 'Membership Deals',
      isMemberDeal: true,
    ),
    EcommerceProduct(
      id: '5',
      name: 'Premium Laptop Bag',
      image: '💼',
      originalPrice: 3500,
      discountedPrice: 2100,
      discountPercentage: 40,
      category: 'Fashion Deals',
    ),
    EcommerceProduct(
      id: '6',
      name: 'Stainless Steel Flask',
      image: '🧪',
      originalPrice: 1200,
      discountedPrice: 900,
      discountPercentage: 25,
      category: 'Grocery Deals',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ecommerceProvider = Provider.of<EcommerceProvider>(context);
    final filteredHistory = products.where((p) {
      if (selectedCategory == 'All Deals') return true;
      return p.category == selectedCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Deals & Offers', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.blue),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.blue),
            onPressed: () => _showFilterDrawer(context, ecommerceProvider),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.blue),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
              ),
              if (ecommerceProvider.cartItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${ecommerceProvider.cartItems.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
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
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: banners[index]['color'],
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      banners[index]['title'],
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),

            // Category Tabs
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SizedBox(
                height: 45,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedCategory == categories[index];
                    return GestureDetector(
                      onTap: () => setState(() => selectedCategory = categories[index]),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                          border: isSelected ? null : Border.all(color: Colors.grey[300]!),
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Membership Deals Header (Horizontal Warning if Not Member)
            if (ecommerceProvider.isMember) ...[
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 24),
                    SizedBox(width: 8),
                    Text('Membership Only Deals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
              ),
            ],

            // Deals Grid
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemCount: filteredHistory.length,
                itemBuilder: (context, index) {
                  final product = filteredHistory[index];
                  if (product.isMemberDeal && !ecommerceProvider.isMember) return const SizedBox.shrink();
                  return DealCard(product: product);
                },
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showFilterDrawer(BuildContext context, EcommerceProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filters', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
                const SizedBox(height: 24),
                const Text('User Role', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  children: ['Trader', 'Distributor', 'Merchandise'].map((role) {
                    final isSelected = provider.currentRole == role;
                    return ChoiceChip(
                      label: Text(role),
                      selected: isSelected,
                      selectedColor: Colors.blue,
                      onSelected: (val) {
                        provider.setRole(role);
                        setModalState(() {});
                      },
                      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                const Text('Membership Status', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                SwitchListTile(
                  title: const Text('Exclusive Membership Access'),
                  value: provider.isMember,
                  activeColor: Colors.orange,
                  onChanged: (val) {
                    provider.toggleMembership();
                    setModalState(() {});
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('Apply Filters', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }
}

class DealCard extends StatelessWidget {
  final EcommerceProduct product;
  const DealCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EcommerceProvider>(context, listen: false);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3))],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image Placeholder
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey[50], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
                  alignment: Alignment.center,
                  child: Text(product.image, style: const TextStyle(fontSize: 48)),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
                    child: Text('${product.discountPercentage}% OFF', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                  ),
                ),
                if (product.isMemberDeal)
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(Icons.star, color: Colors.orange, size: 20),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text('₹${product.discountedPrice.toInt()}', style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 4),
                    Text('₹${product.originalPrice.toInt()}', style: const TextStyle(color: Colors.grey, fontSize: 11, decoration: TextDecoration.lineThrough)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      provider.addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${product.name} added to cart'), duration: const Duration(seconds: 1), backgroundColor: Colors.blue));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Add to Cart', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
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
