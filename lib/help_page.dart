import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildHelpHeader(),
          const SizedBox(height: 32),
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildFAQItem(
            'How do I create an account?',
            'Tap the "Create an account" button on the home screen and follow the steps.',
          ),
          _buildFAQItem(
            'Is my data secure?',
            'Yes, we use end-to-end encryption to protect all your data.',
          ),
          _buildFAQItem(
            'How do I reset my password?',
            'Go to Settings > Account > Reset Password and follow the instructions.',
          ),
          _buildFAQItem(
            'Can I use multiple services?',
            'Absolutely! Your account gives you access to all our services.',
          ),
          const SizedBox(height: 32),
          _buildContactSection(),
        ],
      ),
    );
  }

  Widget _buildHelpHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0066FF), Color(0xFF00BFFF)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.help_outline,
            size: 60,
            color: Colors.white,
          ),
          SizedBox(height: 16),
          Text(
            'How can we help you?',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'We\'re here to assist you 24/7',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            answer,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact Us',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildContactCard(
          Icons.email_outlined,
          'Email Support',
          'support@sysind.com',
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          Icons.phone_outlined,
          'Phone Support',
          '+1 (555) 123-4567',
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          Icons.chat_outlined,
          'Live Chat',
          'Available 24/7',
        ),
      ],
    );
  }

  Widget _buildContactCard(IconData icon, String title, String info) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: const Color(0xFF0066FF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF0066FF),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(info),
      ),
    );
  }
}
