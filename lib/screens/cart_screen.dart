import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Product>>(
      valueListenable: cart,
      builder: (context, items, _) {
        final total = items.fold<double>(0, (sum, p) => sum + p.price);

        return Scaffold(
          appBar: AppBar(title: const Text('Cart')),
          body: items.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.shopping_cart_outlined,
                          size: 64, color: Colors.grey),
                      Text('Your cart is empty'),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final product = items[index];
                    return ListTile(
                      leading: Image.asset(product.imagePath, width: 56),
                      title: Text(product.name),
                      subtitle: Text(product.priceText),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () => removeFromCart(index),
                      ),
                    );
                  },
                ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: items.isEmpty
                    ? null
                    : () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Bu bir simülasyondur.')),
                        ),
                child: Text('Checkout (\$${total.toStringAsFixed(0)})'),
              ),
            ),
          ),
        );
      },
    );
  }
}