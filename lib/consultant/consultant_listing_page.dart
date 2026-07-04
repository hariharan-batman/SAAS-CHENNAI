import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'consultant_state.dart';
import 'consultant_profile_page.dart';

class ConsultantCard extends StatelessWidget {
  final ConsultantProfile profile;

  const ConsultantCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          CircleAvatar(
            radius: 36,
            backgroundImage: NetworkImage(profile.avatarUrl),
            backgroundColor: const Color(0xFFE0E7FF),
          ),
          const SizedBox(height: 12),
          Text(profile.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF111827))),
          const SizedBox(height: 4),
          Text(profile.role, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 16),
          
          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: profile.isConnected ? null : () {
                      Provider.of<ConsultantProvider>(context, listen: false).connectWithConsultant(profile.id);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Connection Request Sent!')));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      disabledBackgroundColor: const Color(0xFF9CA3AF),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: Text(profile.isConnected ? 'Pending' : 'Connect', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ConsultantProfilePage(profile: profile)));
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF2563EB),
                      side: const BorderSide(color: Color(0xFF2563EB)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('View', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class ConsultantListingPage extends StatelessWidget {
  final String categoryName;

  const ConsultantListingPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Determine crossAxisCount based on screen width
    final double width = MediaQuery.of(context).size.width;
    final int gridColumns = width > 800 ? 4 : (width > 600 ? 3 : 2);
    
    final consultants = Provider.of<ConsultantProvider>(context).consultants;
    // Mock filter based on category, here we just show all
    final filteredConsultants = categoryName == 'All Consultants' 
        ? consultants 
        : consultants.where((c) => c.role.contains(categoryName.split(' ')[0])).toList();
    
    final displayConsultants = filteredConsultants.isEmpty ? consultants : filteredConsultants;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: categoryName != 'All Consultants' ? const BackButton(color: Color(0xFF2563EB)) : null,
        titleSpacing: categoryName != 'All Consultants' ? 0 : 16,
        title: Text('Connect with best $categoryName', style: const TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main Grid Area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridColumns,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.75, // Taller cards
                    ),
                    itemCount: displayConsultants.length,
                    itemBuilder: (context, index) {
                      return ConsultantCard(profile: displayConsultants[index]);
                    },
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),

          // Optional Sidebar for Web View
          if (width > 800)
            Container(
              width: 300,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xFFF9FAFB),
                border: Border(left: BorderSide(color: Color(0xFFE5E7EB))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Manage My Network', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 24),
                  _buildSidebarItem(Icons.people, 'Connections', '124'),
                  _buildSidebarItem(Icons.contacts, 'Contacts', '89'),
                  _buildSidebarItem(Icons.group_add, 'Following & Followers', '340'),
                  _buildSidebarItem(Icons.event, 'Events', '2'),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String label, String trailing) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6B7280), size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 15, color: Color(0xFF4B5563), fontWeight: FontWeight.w500))),
          Text(trailing, style: const TextStyle(fontSize: 14, color: Color(0xFF2563EB), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
