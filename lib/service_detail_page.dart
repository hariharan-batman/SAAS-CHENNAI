import 'package:flutter/material.dart';

class ServiceDetailPage extends StatelessWidget {
  final String serviceName;
  final IconData icon;
  final Color color;

  const ServiceDetailPage({
    super.key,
    required this.serviceName,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 32),
            _buildContent(context),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActions(context),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 50),
          ),
          const SizedBox(height: 20),
          Text(
            serviceName,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _getServiceDescription(serviceName),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Features',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ..._getFeatures(serviceName).map((feature) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildFeatureItem(feature),
            );
          }).toList(),
          const SizedBox(height: 32),
          const Text(
            'How it Works',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildStep(1, 'Sign up', 'Create your account in minutes'),
          _buildStep(2, 'Set up', 'Configure your preferences'),
          _buildStep(3, 'Start using', 'Begin using the service immediately'),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check,
            color: color,
            size: 16,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            feature,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep(int number, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.7)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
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
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: color),
                  foregroundColor: color,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Learn More',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Get Started',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getServiceDescription(String name) {
    switch (name) {
      case 'Cloud':
        return 'Secure cloud storage with easy access from anywhere. Store, sync, and share your files safely.';
      case 'Diary':
        return 'Your personal digital diary with privacy and security. Keep your thoughts organized and safe.';
      case 'Tender':
        return 'Manage tenders and bids efficiently. Track opportunities and submit proposals with ease.';
      case 'Freespeech':
        return 'Express yourself freely while staying secure. Share your thoughts with confidence.';
      case 'Magazine':
        return 'Access digital magazines and publications. Stay informed with curated content.';
      case 'Travel':
        return 'Plan and book your travels seamlessly. Get the best deals and travel recommendations.';
      case 'Nearby':
        return 'Discover places and services near you. Find what you need in your local area.';
      case 'New\nProject':
        return 'Start new projects with powerful tools. Collaborate and manage tasks efficiently.';
      case 'Service':
        return 'Get help when you need it. Our support team is here for you 24/7.';
      case 'Rent':
        return 'Find rental properties easily. Browse listings and connect with landlords.';
      case 'Team+':
        return 'Collaborate with your team effectively. Project management made simple.';
      case 'Indub':
        return 'Industrial solutions for your business. Streamline your operations.';
      case 'Consultant':
        return 'Professional consulting services. Get expert advice for your business.';
      case 'Hirehouse':
        return 'Recruitment and hiring made easy. Find the perfect candidates for your team.';
      default:
        return 'A comprehensive service designed to meet your digital needs with security and ease.';
    }
  }

  List<String> _getFeatures(String name) {
    switch (name) {
      case 'Cloud':
        return [
          'Unlimited storage space',
          'Automatic synchronization across devices',
          'End-to-end encryption',
          'File sharing with permission controls',
          'Offline access to files',
        ];
      case 'Diary':
        return [
          'Password protected entries',
          'Rich text formatting',
          'Add photos and attachments',
          'Cloud backup',
          'Search through entries',
        ];
      case 'Travel':
        return [
          'Best price guarantees',
          'Flexible booking options',
          'Travel insurance included',
          '24/7 customer support',
          'Loyalty rewards program',
        ];
      default:
        return [
          'User-friendly interface',
          'Secure and private',
          'Multi-platform support',
          'Regular updates',
          '24/7 customer support',
        ];
    }
  }
}
