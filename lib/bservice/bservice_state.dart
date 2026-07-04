import 'package:flutter/material.dart';

class BusinessService {
  final String id;
  final String name;
  final IconData icon;
  final String description;
  final double price;
  final String category;
  final bool isDeal;
  final double originalPrice;

  BusinessService({
    required this.id,
    required this.name,
    required this.icon,
    this.description = '',
    this.price = 0,
    required this.category,
    this.isDeal = false,
    this.originalPrice = 0,
  });
}

class BServiceCartItem {
  final BusinessService service;
  int quantity;

  BServiceCartItem({required this.service, this.quantity = 1});

  double get subtotal => service.price * quantity;
}

enum AppointmentStatus { upcoming, completed, cancelled }

class Appointment {
  final String id;
  final BusinessService service;
  final String companyName;
  final DateTime dateTime;
  final String location;
  final String? notes;
  AppointmentStatus status;

  Appointment({
    required this.id,
    required this.service,
    required this.companyName,
    required this.dateTime,
    required this.location,
    this.notes,
    this.status = AppointmentStatus.upcoming,
  });
}

class BServiceProvider with ChangeNotifier {
  String _pincode = '';
  final List<BServiceCartItem> _cartItems = [];
  String _appliedCoupon = '';

  // Mock appointments for demo
  final List<Appointment> _appointments = [
    Appointment(
      id: 'a1',
      service: BusinessService(id: '1', name: 'Property Management', icon: Icons.maps_home_work, category: 'Real Estate'),
      companyName: 'Gind',
      dateTime: DateTime.now().add(const Duration(days: 2, hours: 4)),
      location: '123 Main St, Tech Park',
      notes: 'Please bring ID proof',
      status: AppointmentStatus.upcoming,
    ),
    Appointment(
      id: 'a2',
      service: BusinessService(id: '3', name: 'Operational Consulting', icon: Icons.settings, category: 'Operations'),
      companyName: 'BuildPro',
      dateTime: DateTime.now().subtract(const Duration(days: 5)),
      location: 'Online (Zoom)',
      status: AppointmentStatus.completed,
    ),
    Appointment(
      id: 'a3',
      service: BusinessService(id: '5', name: 'Security Audit', icon: Icons.security, category: 'Security'),
      companyName: 'SecureTech',
      dateTime: DateTime.now().subtract(const Duration(days: 10)),
      location: 'Office Site B',
      status: AppointmentStatus.cancelled,
    ),
  ];

  String get pincode => _pincode;
  List<BServiceCartItem> get cartItems => _cartItems;
  String get appliedCoupon => _appliedCoupon;
  List<Appointment> get appointments => _appointments;

  void setPincode(String code) {
    _pincode = code;
    notifyListeners();
  }

  void addToCart(BusinessService service) {
    final existingIndex = _cartItems.indexWhere((item) => item.service.id == service.id);
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(BServiceCartItem(service: service));
    }
    notifyListeners();
  }

  void removeFromCart(String id) {
    _cartItems.removeWhere((item) => item.service.id == id);
    notifyListeners();
  }

  void applyCoupon(String coupon) {
    _appliedCoupon = coupon;
    notifyListeners();
  }

  void cancelAppointment(String id) {
    final index = _appointments.indexWhere((a) => a.id == id);
    if (index >= 0) {
      _appointments[index].status = AppointmentStatus.cancelled;
      notifyListeners();
    }
  }

  void addAppointment(Appointment appt) {
    _appointments.add(appt);
    notifyListeners();
  }

  double get totalAmount => _cartItems.fold(0, (sum, item) => sum + item.subtotal);
  
  double get discount {
    if (_appliedCoupon == 'SERVICE10') return totalAmount * 0.1;
    if (_appliedCoupon == 'STARTUP20') return totalAmount * 0.2;
    return 0;
  }

  double get finalAmount => totalAmount - discount;
}
