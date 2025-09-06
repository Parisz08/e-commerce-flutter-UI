import 'package:flutter/material.dart';
import '../models/product.dart';

class OrderProvider with ChangeNotifier {
  final List<Product> _orders = [];

  List<Product> get orders => List.unmodifiable(_orders);

  void addOrder(Product p) {
    _orders.add(p);
    notifyListeners();
  }

  void removeOrder(Product p) {
    _orders.remove(p);
    notifyListeners();
  }

  void clear() {
    _orders.clear();
    notifyListeners();
  }
}
