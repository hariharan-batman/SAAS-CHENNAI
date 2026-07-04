import 'package:flutter/material.dart';

class ConsultantCategory {
  final String id;
  final String name;
  final IconData icon;

  ConsultantCategory({required this.id, required this.name, required this.icon});
}

class ConsultantProfile {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;
  final int experienceYears;
  final String description;
  final List<String> skills;
  final double rating;
  bool isConnected;

  ConsultantProfile({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarUrl,
    required this.experienceYears,
    required this.description,
    required this.skills,
    required this.rating,
    this.isConnected = false,
  });
}

class NetworkUser {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;
  final String type; // connection, contact, follower

  NetworkUser({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarUrl,
    required this.type,
  });
}

class NetworkEvent {
  final String id;
  final String name;
  final DateTime date;

  NetworkEvent({required this.id, required this.name, required this.date});
}

class ConsultantProvider with ChangeNotifier {
  final List<ConsultantCategory> categories = [
    ConsultantCategory(id: 'c1', name: 'Sales Consultant', icon: Icons.trending_up),
    ConsultantCategory(id: 'c2', name: 'MEP Consultant', icon: Icons.engineering),
    ConsultantCategory(id: 'c3', name: 'Industry Consultant', icon: Icons.factory),
    ConsultantCategory(id: 'c4', name: 'Marketing', icon: Icons.campaign),
    ConsultantCategory(id: 'c5', name: 'Product Consultant', icon: Icons.inventory_2),
    ConsultantCategory(id: 'c6', name: 'Startup Consultant', icon: Icons.rocket_launch),
    ConsultantCategory(id: 'c7', name: 'Finance', icon: Icons.attach_money),
    ConsultantCategory(id: 'c8', name: 'Brand Consultant', icon: Icons.branding_watermark),
    ConsultantCategory(id: 'c9', name: 'Architect', icon: Icons.architecture),
    ConsultantCategory(id: 'c10', name: 'Legal / GST', icon: Icons.gavel),
  ];

  final List<ConsultantProfile> consultants = [
    ConsultantProfile(
      id: 'p1',
      name: 'R K Naidu',
      role: 'Sales Consultant',
      avatarUrl: 'https://i.pravatar.cc/150?u=1',
      experienceYears: 12,
      description: 'Expert in driving B2B sales strategies and scaling revenue teams globally.',
      skills: ['B2B Sales', 'Negotiation', 'Team Leadership'],
      rating: 4.8,
    ),
    ConsultantProfile(
      id: 'p2',
      name: 'Meena Sharma',
      role: 'Startup Consultant',
      avatarUrl: 'https://i.pravatar.cc/150?u=2',
      experienceYears: 8,
      description: 'Helping early stage startups refine their product-market fit and secure pre-seed funding.',
      skills: ['Pitching', 'Market Research', 'Agile'],
      rating: 4.9,
    ),
    ConsultantProfile(
      id: 'p3',
      name: 'Arjun Desai',
      role: 'MEP Consultant',
      avatarUrl: 'https://i.pravatar.cc/150?u=3',
      experienceYears: 15,
      description: 'Specialized in large-scale commercial property mechanical, electrical, and plumbing architecture.',
      skills: ['AutoCAD', 'HVAC Design', 'Project Management'],
      rating: 4.7,
    ),
  ];

  final List<NetworkUser> networkUsers = [
    NetworkUser(id: 'n1', name: 'Anita Patel', role: 'HR Consultant', avatarUrl: 'https://i.pravatar.cc/150?u=4', type: 'connection'),
    NetworkUser(id: 'n2', name: 'Vivek Singh', role: 'Investors', avatarUrl: 'https://i.pravatar.cc/150?u=5', type: 'follower'),
    NetworkUser(id: 'n3', name: 'John Doe', role: 'Product Consultant', avatarUrl: 'https://i.pravatar.cc/150?u=6', type: 'connection'),
  ];

  final List<NetworkEvent> events = [
    NetworkEvent(id: 'e1', name: 'Global Startup Summit 2026', date: DateTime.now().add(const Duration(days: 15))),
    NetworkEvent(id: 'e2', name: 'Consultants Meetup Chennai', date: DateTime.now().add(const Duration(days: 4))),
  ];

  void connectWithConsultant(String id) {
    final index = consultants.indexWhere((c) => c.id == id);
    if (index >= 0) {
      consultants[index].isConnected = true;
      notifyListeners();
    }
  }

  void removeNetworkUser(String id) {
    networkUsers.removeWhere((u) => u.id == id);
    notifyListeners();
  }
}
