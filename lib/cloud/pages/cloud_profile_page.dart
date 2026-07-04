import 'package:flutter/material.dart';
import '../components/profile_header.dart';
import '../components/profile_tabs.dart';

class CloudProfilePage extends StatelessWidget {
  const CloudProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            ProfileHeader(
              username: 'Archana Kannan',
              avatarUrl: '',
              postsCount: 0,
              followersCount: 0,
              followingCount: 0,
              isOwnProfile: true,
            ),
            SizedBox(height: 16),
            Divider(height: 1, thickness: 1),
            ProfileTabs(),
          ],
        ),
      ),
    );
  }
}
