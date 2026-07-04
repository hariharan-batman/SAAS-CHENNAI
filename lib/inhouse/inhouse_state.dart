import 'package:flutter/material.dart';

class InHouseCategory {
  final String id;
  final String name;
  final IconData icon;

  InHouseCategory({required this.id, required this.name, required this.icon});
}

class InHouseCompany {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final int experienceYears;
  final double rating;
  final String reviewsCount;
  final List<String> offeredServices;

  InHouseCompany({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.experienceYears,
    required this.rating,
    required this.reviewsCount,
    required this.offeredServices,
  });
}

class InHouseProvider with ChangeNotifier {
  final List<InHouseCategory> services = [
    InHouseCategory(id: 's1', name: 'Civil Work', icon: Icons.architecture_rounded),
    InHouseCategory(id: 's2', name: 'Auditing', icon: Icons.account_balance_rounded),
    InHouseCategory(id: 's3', name: 'Digital Marketing', icon: Icons.campaign_rounded),
    InHouseCategory(id: 's4', name: 'Event Organizer', icon: Icons.celebration_rounded),
    InHouseCategory(id: 's5', name: 'Office Security', icon: Icons.security_rounded),
    InHouseCategory(id: 's6', name: 'Car Rent', icon: Icons.directions_car_rounded),
    InHouseCategory(id: 's7', name: 'Plumbing', icon: Icons.plumbing_rounded),
    InHouseCategory(id: 's8', name: 'Packing & Moving', icon: Icons.local_shipping_rounded),
  ];

  final List<InHouseCategory> products = [
    InHouseCategory(id: 'p1', name: 'Stationary', icon: Icons.edit_rounded),
    InHouseCategory(id: 'p2', name: 'Office Equipment', icon: Icons.print_rounded),
    InHouseCategory(id: 'p3', name: 'Cleaning Products', icon: Icons.cleaning_services_rounded),
    InHouseCategory(id: 'p4', name: 'AC System', icon: Icons.ac_unit_rounded),
    InHouseCategory(id: 'p5', name: 'Furniture', icon: Icons.chair_rounded),
    InHouseCategory(id: 'p6', name: 'Pantry Supplies', icon: Icons.local_cafe_rounded),
    InHouseCategory(id: 'p7', name: 'Safety Gears', icon: Icons.health_and_safety_rounded),
    InHouseCategory(id: 'p8', name: 'Networking Hardware', icon: Icons.router_rounded),
  ];

  final List<InHouseCompany> companies = [
    InHouseCompany(
      id: 'c1',
      name: 'L&T Services Solutions',
      description: 'L&T Bags Rs. 2,935 Crore Order from Qatar.\nOpens at 06:00 PM',
      logoUrl: 'https://i.pravatar.cc/150?img=11',
      experienceYears: 10,
      rating: 4.8,
      reviewsCount: '2.4k',
      offeredServices: ['Civil Work', 'Plumbing', 'Architecture'],
    ),
    InHouseCompany(
      id: 'c2',
      name: 'Alpha Systems & Security',
      description: 'Provides end-to-end office security systems.\nCloses at 08:00 PM',
      logoUrl: 'https://i.pravatar.cc/150?img=12',
      experienceYears: 5,
      rating: 4.5,
      reviewsCount: '800',
      offeredServices: ['Office Security', 'Networking Hardware'],
    ),
    InHouseCompany(
      id: 'c3',
      name: 'Apex Digital Planners',
      description: 'Leading Digital Marketing and Event Organization agency.',
      logoUrl: 'https://i.pravatar.cc/150?img=13',
      experienceYears: 8,
      rating: 4.9,
      reviewsCount: '1.2k',
      offeredServices: ['Digital Marketing', 'Event Organizer'],
    ),
  ];
}
