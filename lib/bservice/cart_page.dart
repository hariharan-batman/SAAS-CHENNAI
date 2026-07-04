import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bservice_state.dart';

class BServiceCartPage extends StatelessWidget {
  const BServiceCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bProvider = Provider.of<BServiceProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('My Cart', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
        leading: const BackButton(color: Colors.blue),
      ),
      body: bProvider.cartItems.isEmpty
          ? _buildEmptyState(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Cart Item List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: bProvider.cartItems.length,
                    separatorBuilder: (context, index) => const Divider(height: 32, color: Color(0xFFF0F0F0)),
                    itemBuilder: (context, index) {
                      final item = bProvider.cartItems[index];
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(color: const Color(0xFFF3F7FA), borderRadius: BorderRadius.circular(12)),
                            alignment: Alignment.center,
                            child: Icon(item.service.icon, color: Colors.blue, size: 28),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(item.service.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
                                    IconButton(
                                      icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                                      onPressed: () => bProvider.removeFromCart(item.service.id),
                                    ),
                                  ],
                                ),
                                const Text('Verified Professional Service', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Quantity: ${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                                    Text('₹${item.subtotal.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 18)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 48),

                  // Coupon Section
                  _buildCouponSection(bProvider),

                  const SizedBox(height: 32),

                  // Details and Contact Section
                  _buildDetailsSection(),

                  const SizedBox(height: 32),

                  // Price Summary
                  _buildPriceSummary(bProvider),

                  const SizedBox(height: 120),
                ],
              ),
            ),
      bottomSheet: bProvider.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))]),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Processing booking request...'), backgroundColor: Colors.orange));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Proceed to Booking', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 120, color: Colors.grey[200]),
            const SizedBox(height: 32),
            const Text('No services added yet', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 8),
            const Text('Book expert business solutions from our professionals.', style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text('Explore Services', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponSection(BServiceProvider provider) {
    final controller = TextEditingController(text: provider.appliedCoupon);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Apply Coupon', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Enter code (SERVICE10)',
                  filled: true,
                  fillColor: const Color(0xFFF3F7FA),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () => provider.applyCoupon(controller.text.toUpperCase()),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text('Apply', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        if (provider.appliedCoupon.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text('Coupon ${provider.appliedCoupon} Applied! 🏆', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
      ],
    );
  }

  Widget _buildDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Booking Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!)),
          child: const Column(
            children: [
              Row(
                children: [
                  Icon(Icons.person_outline, color: Colors.grey, size: 20),
                  SizedBox(width: 12),
                  Text('Bhadresh (Admin)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.schedule, color: Colors.grey, size: 20),
                  SizedBox(width: 12),
                  Text('Preferred: Next week Monday', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSummary(BServiceProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: const Color(0xFFF3F7FA), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Price Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 24),
          _summaryRow('Total Amount', '₹${provider.totalAmount.toInt()}'),
          const SizedBox(height: 12),
          _summaryRow('Service Discount', '- ₹${provider.discount.toInt()}', color: Colors.green),
          const SizedBox(height: 12),
          _summaryRow('Convenience Charge', '₹0', isBold: false),
          const SizedBox(height: 20),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Final Payable', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
              Text('₹${provider.finalAmount.toInt()}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isBold = true, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text(value, style: TextStyle(color: color ?? Colors.black87, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 16)),
      ],
    );
  }
}
