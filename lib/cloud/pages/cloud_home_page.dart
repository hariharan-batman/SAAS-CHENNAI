import 'package:flutter/material.dart';
import '../components/story_list.dart';
import '../components/post_card.dart';

class CloudHomePage extends StatelessWidget {
  const CloudHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Cloud',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Simulate refresh
          await Future.delayed(const Duration(seconds: 1));
        },
        child: CustomScrollView(
          slivers: [
            // Story List
            const SliverToBoxAdapter(
              child: StoryList(),
            ),

            // Divider
            SliverToBoxAdapter(
              child: Divider(
                height: 1,
                thickness: 1,
                color: Colors.grey.shade200,
              ),
            ),

            // Posts Feed
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return PostCard(
                      companyName: _samplePosts[index]['company']!,
                      location: _samplePosts[index]['location']!,
                      imageUrl: _samplePosts[index]['image']!,
                      likes: int.parse(_samplePosts[index]['likes']!),
                      caption: _samplePosts[index]['caption']!,
                      commentPreview: _samplePosts[index]['comment']!,
                    );
                  },
                  childCount: _samplePosts.length,
                ),
              ),
            ),

            // Bottom spacing
            const SliverToBoxAdapter(
              child: SizedBox(height: 80),
            ),
          ],
        ),
      ),
    );
  }

  static final List<Map<String, String>> _samplePosts = [
    {
      'company': 'Medissed India Private Limited',
      'location': 'Chennai',
      'image': 'https://picsum.photos/600/400?random=1',
      'likes': '100',
      'caption': 'Grab your opportunities! Join us at medib@6-comments',
      'comment': 'View all 6 comments',
    },
    {
      'company': 'Gind Infra Private Limited',
      'location': 'Mumbai',
      'image': 'https://picsum.photos/600/400?random=2',
      'likes': '245',
      'caption': 'Innovative infrastructure solutions for tomorrow',
      'comment': 'View all 12 comments',
    },
    {
      'company': '360 Groups',
      'location': 'Delhi',
      'image': 'https://picsum.photos/600/400?random=3',
      'likes': '189',
      'caption': 'Complete solutions for your business needs',
      'comment': 'View all 8 comments',
    },
    {
      'company': '360 Shopie',
      'location': 'Bangalore',
      'image': 'https://picsum.photos/600/400?random=4',
      'likes': '367',
      'caption': 'Shop smarter, live better! New arrivals this week.',
      'comment': 'View all 23 comments',
    },
  ];
}
