import 'package:flutter/material.dart';
import 'package:mini_shopping_app/models/Product Model.dart';
import 'package:mini_shopping_app/services/API Service.dart';
class ProductViewModel with ChangeNotifier {
  List<Product> _products = [];
  List<Product> get products => _products;
  List<Product> _cart = [];
  List<Product> get cart => _cart;
  double get totalPrice =>
      _cart.fold(0, (sum, item) => sum + item.price);
  Future<void> loadProducts() async {
    _products = await ApiService.fetchProducts();
    notifyListeners();
  }
  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
  }
  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }
}