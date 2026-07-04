import 'package:flutter/material.dart';

class NotificationList extends StatelessWidget {
  final String activeTab;

  const NotificationList({
    super.key,
    required this.activeTab,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'company': 'Gind Infra Private Limited',
        'location': 'Chennai',
        'message': 'Started following you',
        'time': '1 hr ago',
        'isRead': false,
      },
      {
        'company': 'Medissed India Private Limited',
        'location': 'Chennai',
        'message': 'Liked your post',
        'time': '3h',
        'isRead': false,
      },
      {
        'company': '360 shopie',
        'location': 'Chennai',
        'message': 'Commented on your post',
        'time': '1 day',
        'isRead': true,
      },
      {
        'company': '360 Groups',
        'location': 'Chennai',
        'message': 'Shared your post',
        'time': '3 days',
        'isRead': true,
      },
      {
        'company': 'Udia',
        'location': 'Chennai',
        'message': 'Tagged you in a post',
        'time': '4 days',
        'isRead': true,
      },
      {
        'company': 'Gand Groups',
        'location': 'Chennai',
        'message': 'Invited you to follow',
        'time': '1 week ago',
        'isRead': true,
      },
      {
        'company': '360 A Complete',
        'location': 'Chennai',
        'message': 'Mentioned you in a comment',
        'time': '2 weeks ago',
        'isRead': true,
      },
    ];

    return ListView.builder(
      itemCount: notifications.length,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        final isRead = notification['isRead'] as bool;

        return Container(
          color: isRead ? Colors.white : Colors.blue.shade50,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.blue.shade100,
              child: Text(
                notification['company']![0],
                style: TextStyle(
                  color: Colors.blue.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            title: Text(
              notification['company']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification['location']!,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  notification['message']!,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  notification['time']!,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
                if (!isRead) ...[
                  const SizedBox(height: 4),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
