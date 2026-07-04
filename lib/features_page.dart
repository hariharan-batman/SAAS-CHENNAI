import 'package:flutter/material.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Features'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildFeatureCard(
            'Secure Connection',
            'Your data is protected with end-to-end encryption',
            Icons.security,
            Colors.blue,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            'Professional Tools',
            'Access to professional-grade tools and services',
            Icons.business_center,
            Colors.orange,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            'Confidential Data',
            'We keep your personal information completely private',
            Icons.privacy_tip,
            Colors.green,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            'Business Ready',
            'Designed specifically for business needs',
            Icons.work,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
      String title, String description, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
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
