import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'inhouse_state.dart';
import 'inhouse_company_list_page.dart';

class ProductGridCard extends StatelessWidget {
  final InHouseCategory category;

  const ProductGridCard({super.key, required this.category});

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
                color: const Color(0xFFF3F4F6),
                shape: BoxShape.circle,
              ),
              child: Icon(category.icon, color: const Color(0xFF4B5563), size: 32),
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

class InHouseProductsPage extends StatelessWidget {
  const InHouseProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Provider.of<InHouseProvider>(context).products;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('All Products', style: TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.bold, fontSize: 20)),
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
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductGridCard(category: products[index]);
              },
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
