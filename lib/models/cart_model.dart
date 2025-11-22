import 'package:flutter/foundation.dart';

class Product {
  final String name;
  final String image;
  final int price;

  Product({required this.name, required this.image, required this.price});
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  int get totalItems => _items.length;

  int get totalHarga {
    int total = 0;
    for (var item in _items) {
      total += item.price;
    }
    return total;
  }

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearChart() {
    _items.clear();
    notifyListeners();
  }
}
