import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

Future<List<Product>> loadProducts() async {
  final text = await rootBundle.loadString('assets/data/products.json');
  final json = jsonDecode(text) as Map<String, dynamic>;
  final list = json['data'] as List;
  return list.map((item) => Product.fromJson(item)).toList();
}