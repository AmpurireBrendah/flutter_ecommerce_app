import 'package:flutter/material.dart';
import 'product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ USE LOCAL IMAGE (if using assets)
            Image.asset(
              product.imagePath,
              width: 300.0,
              height: 400.0,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "\$${product.price}",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(product.description),
          ],
        ),
      ),

      // ✅ UPDATED BUTTON WITH MESSAGE
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("${product.name} added to cart"),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }
}