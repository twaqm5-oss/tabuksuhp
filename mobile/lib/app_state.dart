import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/product.dart';
import 'models/cart_item.dart';
import 'models/order.dart';

const _kProductsKey = 'products_json';

class AppState extends ChangeNotifier {
  String locale = 'ar';
  String currency = 'SAR';
  final List<CartItem> cartItems = [];
  final List<Order> orders = [];
  final List<Product> products = [];
  bool loadingProducts = false;
  bool _initializedProducts = false;

  void setLocale(String newLocale) {
    locale = newLocale;
    notifyListeners();
  }

  void setCurrency(String newCurrency) {
    currency = newCurrency;
    notifyListeners();
  }

  Future<void> initializeProducts() async {
    if (_initializedProducts) return;
    loadingProducts = true;
    notifyListeners();
    await loadProducts();
    _initializedProducts = true;
    loadingProducts = false;
    notifyListeners();
  }

  Future<void> loadProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final storedJson = prefs.getString(_kProductsKey);
    if (storedJson != null && storedJson.isNotEmpty) {
      final items = json.decode(storedJson) as List<dynamic>;
      products.clear();
      products.addAll(items.map((item) => Product.fromJson(item as Map<String, dynamic>)));
      return;
    }

    final assetJson = await rootBundle.loadString('lib/data/products.json');
    final items = json.decode(assetJson) as List<dynamic>;
    products.clear();
    products.addAll(items.map((item) => Product.fromJson(item as Map<String, dynamic>)));
  }

  Future<void> saveProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(products.map((product) => product.toJson()).toList());
    await prefs.setString(_kProductsKey, jsonString);
  }

  void setProducts(List<Product> newProducts) {
    products.clear();
    products.addAll(newProducts);
    saveProducts();
    notifyListeners();
  }

  void addProduct(Product product) {
    products.add(product);
    saveProducts();
    notifyListeners();
  }

  void removeProduct(String productId) {
    products.removeWhere((product) => product.id == productId);
    saveProducts();
    notifyListeners();
  }

  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }

  double get cartTotal => cartItems.fold(
        0,
        (sum, item) => sum + item.product.price * item.quantity,
      );

  void addToCart(Product product) {
    final existing = cartItems.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(product: product, quantity: 0),
    );
    if (existing.quantity == 0) {
      cartItems.add(CartItem(product: product, quantity: 1));
    } else {
      existing.quantity += 1;
    }
    notifyListeners();
  }

  void removeFromCartItem(String productId) {
    cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    removeFromCartItem(productId);
  }

  void placeOrder() {
    if (cartItems.isEmpty) return;
    orders.add(
      Order(
        id: 'O${orders.length + 1}',
        items: List.from(cartItems),
        total: cartTotal,
        status: 'قيد التجهيز',
      ),
    );
    clearCart();
    notifyListeners();
  }
}
