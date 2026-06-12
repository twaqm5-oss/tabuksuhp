import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class ApiService {
  Future<List<Product>> fetchProducts() async {
    final data = await rootBundle.loadString('lib/data/products.json');
    final items = json.decode(data) as List<dynamic>;
    return items.map((item) {
      return Product(
        id: item['id'] as String,
        name: item['name'] as String,
        description: item['description'] as String,
        price: (item['price'] as num).toDouble(),
        imageUrl: item['imageUrl'] as String,
      );
    }).toList();
  }
}
