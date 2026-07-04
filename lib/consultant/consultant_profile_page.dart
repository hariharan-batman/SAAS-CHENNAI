import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'consultant_state.dart';

class SkillChip extends StatelessWidget {
  final String label;

  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E7FF),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.w600, fontSize: 13),
      ),
    );
  }
}

class ConsultantProfilePage extends StatelessWidget {
  final ConsultantProfile profile;

  const ConsultantProfilePage({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF2563EB)),
        titleSpacing: 0,
        title: const Text('Profile', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: const Color(0xFFE0E7FF),
                    backgroundImage: NetworkImage(profile.avatarUrl),
                  ),
                  const SizedBox(height: 16),
                  Text(profile.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
                  const SizedBox(height: 4),
                  Text(profile.role, style: const TextStyle(fontSize: 16, color: Color(0xFF4B5563), fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      const SizedBox(width: 4),
                      Text('${profile.rating}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(width: 16),
                      const Icon(Icons.work_history, color: Color(0xFF9CA3AF), size: 18),
                      const SizedBox(width: 4),
                      Text('${profile.experienceYears}+ years exp', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF6B7280))),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Expanded(
                        child: ElevatedButton.icon(
                          onPressed: profile.isConnected ? null : () {
                            Provider.of<ConsultantProvider>(context, listen: false).connectWithConsultant(profile.id);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Connection Request Sent!')));
                          },
                          icon: Icon(profile.isConnected ? Icons.check : Icons.person_add, size: 18),
                          label: Text(profile.isConnected ? 'Pending' : 'Connect'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: const Color(0xFF9CA3AF),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                            elevation: 0,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.message_rounded, size: 18),
                          label: const Text('Message'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF2563EB),
                            side: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5)),
                        child: IconButton(
                          icon: const Icon(Icons.call, color: Color(0xFF10B981)),
                          onPressed: () {},
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),

            // About Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 12),
                  Text(profile.description, style: const TextStyle(fontSize: 15, color: Color(0xFF4B5563), height: 1.5)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Skills Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Skills & Expertise', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 16),
                  Wrap(
                    children: profile.skills.map((skill) => SkillChip(label: skill)).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Reviews Placeholder
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 16),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=a'), backgroundColor: Color(0xFFF3F4F6)),
                    title: const Text('Anjali Kumar', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Highly professional and insightful consulting. Helped us scale rapidly!', style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
                    trailing: const Icon(Icons.star, color: Colors.orange, size: 16),
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
