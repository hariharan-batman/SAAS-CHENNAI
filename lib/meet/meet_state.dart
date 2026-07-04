import 'package:flutter/material.dart';

class MeetMember {
  final String id;
  final String name;
  final String avatarUrl;

  MeetMember({required this.id, required this.name, required this.avatarUrl});
}

class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final DateTime timestamp;

  ChatMessage({required this.id, required this.text, required this.isMe, required this.timestamp});
}

class MeetRecording {
  final String id;
  final String title;
  final String duration;
  final DateTime date;

  MeetRecording({required this.id, required this.title, required this.duration, required this.date});
}

class MeetGroup {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  MeetGroup({required this.id, required this.name, required this.icon, required this.color});
}

class MeetProvider with ChangeNotifier {
  final List<MeetMember> currentTeamMembers = [
    MeetMember(id: '1', name: 'John', avatarUrl: 'https://i.pravatar.cc/150?u=1'),
    MeetMember(id: '2', name: 'Meena', avatarUrl: 'https://i.pravatar.cc/150?u=2'),
    MeetMember(id: '3', name: 'Arjun', avatarUrl: 'https://i.pravatar.cc/150?u=3'),
    MeetMember(id: '4', name: 'Priya', avatarUrl: 'https://i.pravatar.cc/150?u=4'),
  ];

  final List<MeetGroup> discoveryGroups = [
    MeetGroup(id: 'g1', name: 'Developers Circle', icon: Icons.code, color: const Color(0xFF2563EB)),
    MeetGroup(id: 'g2', name: 'Marketing Hub', icon: Icons.campaign, color: const Color(0xFFF59E0B)),
    MeetGroup(id: 'g3', name: 'Startup Founders', icon: Icons.lightbulb, color: const Color(0xFF10B981)),
    MeetGroup(id: 'g4', name: 'Designers Network', icon: Icons.brush, color: const Color(0xFF8B5CF6)),
    MeetGroup(id: 'g5', name: 'Finance Team', icon: Icons.attach_money, color: const Color(0xFFEF4444)),
    MeetGroup(id: 'g6', name: 'HR Connect', icon: Icons.people, color: const Color(0xFF06B6D4)),
  ];

  final List<ChatMessage> chatHistory = [
    ChatMessage(id: 'm1', text: 'Hey team, prep for the 3 PM meeting!', isMe: false, timestamp: DateTime.now().subtract(const Duration(minutes: 60))),
    ChatMessage(id: 'm2', text: 'Got it. I have the presentation ready.', isMe: true, timestamp: DateTime.now().subtract(const Duration(minutes: 45))),
    ChatMessage(id: 'm3', text: 'Awesome, see you all there.', isMe: false, timestamp: DateTime.now().subtract(const Duration(minutes: 10))),
  ];

  final List<MeetRecording> recentRecordings = [
    MeetRecording(id: 'r1', title: 'Team Meeting - Jan 12', duration: '45:20', date: DateTime.now().subtract(const Duration(days: 2))),
    MeetRecording(id: 'r2', title: 'Client Sync: Proj A', duration: '22:15', date: DateTime.now().subtract(const Duration(days: 4))),
    MeetRecording(id: 'r3', title: 'Design Review', duration: '1:10:05', date: DateTime.now().subtract(const Duration(days: 10))),
  ];

  void sendMessage(String text) {
    chatHistory.add(ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isMe: true,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }
}
