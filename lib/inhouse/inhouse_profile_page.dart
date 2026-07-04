import 'package:flutter/material.dart';

class InHouseProfilePage extends StatelessWidget {
  const InHouseProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE0E7FF),
                  border: Border.all(color: const Color(0xFF2563EB), width: 2),
                ),
                child: const Icon(Icons.person, size: 50, color: Color(0xFF2563EB)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('SysInd User', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
            const Text('Internal Operations', style: TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
            
            const SizedBox(height: 32),
            
            ListTile(
              leading: const Icon(Icons.history, color: Color(0xFF4B5563)),
              title: const Text('My Pings & Connections'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xFF4B5563)),
              title: const Text('Settings'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Sign Out', style: TextStyle(color: Colors.red)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
