import 'package:flutter/material.dart';

class ConsultantMyProfilePage extends StatelessWidget {
  const ConsultantMyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('My Profile', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF4B5563)),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Card Area
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              color: Colors.white,
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFE0E7FF), width: 3),
                          image: const DecorationImage(
                            image: NetworkImage('https://i.pravatar.cc/150?u=current_user_consultant'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2563EB),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Rakesh Sharma', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
                  const SizedBox(height: 4),
                  const Text('Enterprise Business Leader', style: TextStyle(fontSize: 15, color: Color(0xFF6B7280), fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  const Text('San Francisco, CA', style: TextStyle(fontSize: 13, color: Color(0xFF9CA3AF))),
                ],
              ),
            ),
            
            const Divider(height: 1, color: Color(0xFFE5E7EB)),

            // Stats Board
            Container(
              padding: const EdgeInsets.all(24),
              color: const Color(0xFFF9FAFB),
              child: Row(
                children: [
                   Expanded(
                    child: _buildStatItem('Profile Views', '342'),
                  ),
                  Container(width: 1, height: 40, color: const Color(0xFFE5E7EB)),
                   Expanded(
                    child: _buildStatItem('Connections', '500+'),
                  ),
                  Container(width: 1, height: 40, color: const Color(0xFFE5E7EB)),
                   Expanded(
                    child: _buildStatItem('Saved', '14'),
                  ),
                ],
              ),
            ),
            
            const Divider(height: 1, color: Color(0xFFE5E7EB)),

            // Management Options
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  _buildMenuOption(Icons.badge_outlined, 'Become a Consultant', 'Join our network of experts to offer services.', iconColor: const Color(0xFF10B981)),
                  const Padding(padding: EdgeInsets.only(left: 64), child: Divider(height: 1, color: Color(0xFFF3F4F6))),
                  _buildMenuOption(Icons.message_outlined, 'My Consultations', 'View active chat rooms and consulting history.', iconColor: const Color(0xFF2563EB)),
                  const Padding(padding: EdgeInsets.only(left: 64), child: Divider(height: 1, color: Color(0xFFF3F4F6))),
                  _buildMenuOption(Icons.event_outlined, 'Upcoming Meetings', 'Manage your scheduled video or voice calls.', iconColor: const Color(0xFFF59E0B)),
                  const Padding(padding: EdgeInsets.only(left: 64), child: Divider(height: 1, color: Color(0xFFF3F4F6))),
                  _buildMenuOption(Icons.payment_outlined, 'Payments & Billings', 'Manage invoices, subscriptions, and payouts.', iconColor: const Color(0xFF8B5CF6)),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Log Out Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFEF4444),
                  side: const BorderSide(color: Color(0xFFFCA5A5)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF2563EB))),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF4B5563))),
      ],
    );
  }

  Widget _buildMenuOption(IconData icon, String title, String subtitle, {Color iconColor = const Color(0xFF6B7280)}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF111827))),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFFD1D5DB), size: 16),
      onTap: () {},
    );
  }
}
