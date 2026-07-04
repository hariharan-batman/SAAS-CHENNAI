import 'package:flutter/material.dart';

enum AppointmentStatus { upcoming, completed, cancelled }

class TakeCareService {
  final String id;
  final String name;
  final IconData icon;
  final String description;
  final String category;

  TakeCareService({
    required this.id,
    required this.name,
    required this.icon,
    this.description = '',
    required this.category,
  });
}

class Doctor {
  final String id;
  final String name;
  final String specialization;
  final int experienceYears;
  final double rating;
  final double fee;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.experienceYears,
    required this.rating,
    required this.fee,
  });
}

class TakeCareAppointment {
  final String id;
  final TakeCareService service;
  final String doctorName;
  final String hospitalName;
  final DateTime dateTime;
  final String mode; // In-person / Online consultation
  final String? address;
  final String? notes;
  AppointmentStatus status;

  TakeCareAppointment({
    required this.id,
    required this.service,
    required this.doctorName,
    required this.hospitalName,
    required this.dateTime,
    this.mode = 'In-person',
    this.address,
    this.notes,
    this.status = AppointmentStatus.upcoming,
  });
}

class TakeCareProvider with ChangeNotifier {
  String _searchQuery = '';
  
  // Dummy Healthcare Services
  final List<TakeCareService> services = [
    TakeCareService(id: '1', name: 'General Consultation', icon: Icons.medical_services, category: 'General'),
    TakeCareService(id: '2', name: 'Dental Care', icon: Icons.health_and_safety, category: 'Dental'),
    TakeCareService(id: '3', name: 'Cardiology', icon: Icons.favorite, category: 'Specialist'),
    TakeCareService(id: '4', name: 'Physiotherapy', icon: Icons.directions_run, category: 'Therapy'),
    TakeCareService(id: '5', name: 'Laboratory Tests', icon: Icons.science, category: 'Diagnosis'),
    TakeCareService(id: '6', name: 'Emergency Care', icon: Icons.local_hospital, category: 'Emergency'),
    TakeCareService(id: '7', name: 'Mental Health', icon: Icons.psychology, category: 'Therapy'),
    TakeCareService(id: '8', name: 'Pediatrics', icon: Icons.child_care, category: 'Specialist'),
    TakeCareService(id: '9', name: 'Skin Care', icon: Icons.spa, category: 'Dermatology'),
    TakeCareService(id: '10', name: 'Home Nursing', icon: Icons.home, category: 'Home Care'),
  ];

  // Dummy Appointments
  final List<TakeCareAppointment> _appointments = [
    TakeCareAppointment(
      id: 'a1',
      service: TakeCareService(id: '1', name: 'General Consultation', icon: Icons.medical_services, category: 'General'),
      doctorName: 'Dr. Arun Kumar',
      hospitalName: 'Apollo Clinic',
      dateTime: DateTime.now().add(const Duration(days: 2, hours: 4)),
      mode: 'In-person',
      address: '123 Health Ave, Medical Park',
      notes: 'Please bring previous reports',
      status: AppointmentStatus.upcoming,
    ),
    TakeCareAppointment(
      id: 'a2',
      service: TakeCareService(id: '3', name: 'Cardiology', icon: Icons.favorite, category: 'Specialist'),
      doctorName: 'Dr. Meena Ravi',
      hospitalName: 'City Care Hospital',
      dateTime: DateTime.now().subtract(const Duration(days: 5)),
      mode: 'Online consultation',
      status: AppointmentStatus.completed,
    ),
    TakeCareAppointment(
      id: 'a3',
      service: TakeCareService(id: '2', name: 'Dental Care', icon: Icons.health_and_safety, category: 'Dental'),
      doctorName: 'Dr. Rajesh Patel',
      hospitalName: 'HealthPlus',
      dateTime: DateTime.now().subtract(const Duration(days: 10)),
      mode: 'In-person',
      address: '45 Wellness Blvd',
      status: AppointmentStatus.cancelled,
    ),
  ];

  final List<TakeCareService> _cart = [];

  String get searchQuery => _searchQuery;
  List<TakeCareAppointment> get appointments => _appointments;
  List<TakeCareService> get cart => _cart;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void cancelAppointment(String id) {
    final index = _appointments.indexWhere((a) => a.id == id);
    if (index >= 0) {
      _appointments[index].status = AppointmentStatus.cancelled;
      notifyListeners();
    }
  }

  void addAppointment(TakeCareAppointment appt) {
    _appointments.add(appt);
    notifyListeners();
  }

  void addToCart(TakeCareService service) {
    _cart.add(service);
    notifyListeners();
  }
}
