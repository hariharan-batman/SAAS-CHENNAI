import 'package:flutter/material.dart';

class EcommerceProduct {
  final String id;
  final String name;
  final String image;
  final double originalPrice;
  final double discountedPrice;
  final int discountPercentage;
  final String category;
  final bool isMemberDeal;

  EcommerceProduct({
    required this.id,
    required this.name,
    required this.image,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discountPercentage,
    required this.category,
    this.isMemberDeal = false,
  });
}

class CartItem {
  final EcommerceProduct product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.discountedPrice * quantity;
}

class EcommerceProvider with ChangeNotifier {
  final List<CartItem> _cartItems = [];
  String _currentRole = 'Trader'; // Trader, Distributor, Merchandise
  bool _isMember = true;
  String _appliedCoupon = '';

  List<CartItem> get cartItems => _cartItems;
  String get currentRole => _currentRole;
  bool get isMember => _isMember;
  String get appliedCoupon => _appliedCoupon;

  void addToCart(EcommerceProduct product) {
    final existingIndex = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int delta) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _cartItems[index].quantity += delta;
      if (_cartItems[index].quantity <= 0) {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void applyCoupon(String coupon) {
    _appliedCoupon = coupon;
    notifyListeners();
  }

  double get totalMRP => _cartItems.fold(0, (sum, item) => sum + (item.product.originalPrice * item.quantity));
  
  double get totalDiscount => _cartItems.fold(0, (sum, item) => sum + ((item.product.originalPrice - item.product.discountedPrice) * item.quantity));
  
  double get couponDiscount {
    if (_appliedCoupon == 'SYSIND10') return (totalMRP - totalDiscount) * 0.1;
    if (_appliedCoupon == 'BULK20') return (totalMRP - totalDiscount) * 0.2;
    return 0;
  }

  double get deliveryCharge => _cartItems.isEmpty ? 0 : 100;
  
  double get finalPayable => (totalMRP - totalDiscount - couponDiscount) + deliveryCharge;

  void setRole(String role) {
    _currentRole = role;
    notifyListeners();
  }

  void toggleMembership() {
    _isMember = !_isMember;
    notifyListeners();
  }
}
