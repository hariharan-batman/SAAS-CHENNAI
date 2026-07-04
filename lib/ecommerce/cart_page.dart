import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ecommerce_state.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EcommerceProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('My Cart', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        leading: const BackButton(color: Colors.blue),
      ),
      body: provider.cartItems.isEmpty
          ? _buildEmptyCart(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Cart Item List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.cartItems.length,
                    separatorBuilder: (context, index) => const Divider(height: 32, color: Colors.grey),
                    itemBuilder: (context, index) {
                      final item = provider.cartItems[index];
                      return CartItemCard(item: item);
                    },
                  ),

                  const SizedBox(height: 32),

                  // Coupon Section
                  _buildCouponSection(provider),

                  const SizedBox(height: 32),

                  // Delivery Section
                  _buildDeliverySection(),

                  const SizedBox(height: 32),

                  // Price Summary
                  _buildPriceSummary(provider),

                  const SizedBox(height: 100), // Space for sticky button
                ],
              ),
            ),
      bottomSheet: provider.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Proceeding to checkout...'), backgroundColor: Colors.orange));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Proceed to Checkout', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 120, color: Colors.grey[200]),
          const SizedBox(height: 24),
          const Text('Your cart is empty', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 8),
          const Text('Discover amazing deals on SysInd!', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
            child: const Text('Start Shopping', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponSection(EcommerceProvider provider) {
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
                  hintText: 'Enter coupon code (SYSIND10 / BULK20)',
                  filled: true,
                  fillColor: Colors.grey[50],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () => provider.applyCoupon(controller.text.toUpperCase()),
              style: ElevatedButton.styleFrom(
                backgroundColor: provider.appliedCoupon.isNotEmpty ? Colors.orange : Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Apply', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        if (provider.appliedCoupon.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text('Coupon ${provider.appliedCoupon} Applied! 🎉', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600, fontSize: 12)),
          ),
      ],
    );
  }

  Widget _buildDeliverySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Delivery Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
            Text('Change', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[200]!)),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Deliver to Home (SysInd HQ)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              SizedBox(height: 4),
              Text('123, Tech Park Center, Industrial Estate, Bangalore - 560001', style: TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSummary(EcommerceProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Price Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 16),
          _summaryRow('Total MRP', '₹${provider.totalMRP.toInt()}', isBold: false),
          const SizedBox(height: 12),
          _summaryRow('Product Discount', '- ₹${provider.totalDiscount.toInt()}', color: Colors.green),
          if (provider.couponDiscount > 0) ...[
            const SizedBox(height: 12),
            _summaryRow('Coupon Discount', '- ₹${provider.couponDiscount.toInt()}', color: Colors.green),
          ],
          const SizedBox(height: 12),
          _summaryRow('Delivery Charges', '₹${provider.deliveryCharge.toInt()}', isBold: false),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Final Payable', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
              Text('₹${provider.finalPayable.toInt()}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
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
        Text(value, style: TextStyle(color: color ?? Colors.black87, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 15)),
      ],
    );
  }
}

class CartItemCard extends StatelessWidget {
  final CartItem item;
  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EcommerceProvider>(context, listen: false);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image Placeholder
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
          alignment: Alignment.center,
          child: Text(item.product.image, style: const TextStyle(fontSize: 32)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1),
                  IconButton(icon: const Icon(Icons.close, size: 18, color: Colors.grey), onPressed: () => provider.removeFromCart(item.product.id)),
                ],
              ),
              Text('₹${item.product.discountedPrice.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Quantity Selector
                  Container(
                    decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        IconButton(icon: const Icon(Icons.remove, size: 16), onPressed: () => provider.updateQuantity(item.product.id, -1)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ),
                        IconButton(icon: const Icon(Icons.add, size: 16, color: Colors.blue), onPressed: () => provider.updateQuantity(item.product.id, 1)),
                      ],
                    ),
                  ),
                  Text('₹${item.subtotal.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
