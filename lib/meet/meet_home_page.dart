import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'meet_state.dart';

class MeetingActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const MeetingActionBtn({super.key, required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}

class MeetHomePage extends StatelessWidget {
  const MeetHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final members = Provider.of<MeetProvider>(context).currentTeamMembers;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text(
          'SysInd Meet+',
          style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 22)
        ),
        actions: [
          TextButton(
            onPressed: () {}, 
            child: const Text('Log In', style: TextStyle(color: Color(0xFF4B5563), fontWeight: FontWeight.w600)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 4, top: 10, bottom: 10),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB), 
                foregroundColor: Colors.white, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('Create Account', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search & Dropdown Section
            Container(
              decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search Profession',
                  hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 15),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: const Text('Select Location', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 15)),
                  icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF9CA3AF)),
                  items: const [], // Placeholder
                  onChanged: (val) {},
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Team Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 40), // Balance the flex
                      const Expanded(
                        child: Text(
                          "Director's Team",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF111827)),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(color: const Color(0xFFE0E7FF), borderRadius: BorderRadius.circular(12)),
                        child: IconButton(
                          icon: const Icon(Icons.add, color: Color(0xFF2563EB)),
                          onPressed: () { /* Add Group Action */ },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Avatars List
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: members.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: const Color(0xFFF3F4F6),
                                backgroundImage: NetworkImage(members[index].avatarUrl),
                              ),
                              const SizedBox(height: 8),
                              Text(members[index].name, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF4B5563))),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      MeetingActionBtn(icon: Icons.chat_bubble_rounded, label: 'Chat', color: const Color(0xFF2563EB), onTap: () {}), // Blue
                      MeetingActionBtn(icon: Icons.mic_rounded, label: 'Audio', color: const Color(0xFF10B981), onTap: () {}), // Green
                      MeetingActionBtn(icon: Icons.videocam_rounded, label: 'Video', color: const Color(0xFFF97316), onTap: () {}), // Orange
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
