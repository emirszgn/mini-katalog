import 'package:flutter/foundation.dart';
import '../models/product.dart';

// Sepet değişince onu dinleyen ekranlar yenilenir
final cart = ValueNotifier<List<Product>>([]);

void addToCart(Product product) {
  cart.value = [...cart.value, product];
}

void removeFromCart(int index) {
  cart.value = [...cart.value]..removeAt(index);
}