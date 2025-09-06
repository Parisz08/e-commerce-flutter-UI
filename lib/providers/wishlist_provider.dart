import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistProvider with ChangeNotifier {
  final Set<String> _ids = {};
  final Map<String, Product> _catalog = {};

  bool isFav(Product p) => _ids.contains(p.id);

  void toggle(Product p) {
    _catalog[p.id] = p;
    if (_ids.contains(p.id)) {
      _ids.remove(p.id);
    } else {
      _ids.add(p.id);
    }
    notifyListeners();
  }

  List<Product> get items =>
      _ids.map((id) => _catalog[id]!).toList(growable: false);
}
