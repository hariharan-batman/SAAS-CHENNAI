import 'package:flutter/material.dart';

class SecurityPage extends StatelessWidget {
  const SecurityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSecurityHeader(),
          const SizedBox(height: 32),
          _buildSecurityFeature(
            'End-to-End Encryption',
            'All your data is encrypted from device to server',
            Icons.lock_outline,
            true,
          ),
          const Divider(height: 32),
          _buildSecurityFeature(
            'Two-Factor Authentication',
            'Add an extra layer of security to your account',
            Icons.verified_user_outlined,
            true,
          ),
          const Divider(height: 32),
          _buildSecurityFeature(
            'Biometric Login',
            'Use fingerprint or face recognition',
            Icons.fingerprint,
            false,
          ),
          const Divider(height: 32),
          _buildSecurityFeature(
            'Privacy Controls',
            'Full control over your data and privacy settings',
            Icons.privacy_tip_outlined,
            true,
          ),
          const Divider(height: 32),
          _buildSecurityFeature(
            'Secure Backup',
            'Your data is backed up securely in the cloud',
            Icons.cloud_done_outlined,
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityHeader() {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0066FF), Color(0xFF00BFFF)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0066FF).withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.shield_outlined,
            size: 50,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Your Security, Our Priority',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We use industry-leading security measures to protect your data',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityFeature(
      String title, String description, IconData icon, bool isEnabled) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF0066FF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF0066FF),
            size: 28,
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
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        Icon(
          isEnabled ? Icons.check_circle : Icons.settings,
          color: isEnabled ? Colors.green : Colors.grey,
          size: 24,
        ),
      ],
    );
  }
}
