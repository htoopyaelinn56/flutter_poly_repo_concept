import 'package:cart_ui_module/add_to_cart_button.dart';
import 'package:flutter/material.dart';
import 'package:product_domain_module/product.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Detail'),
      ),
      floatingActionButton: AddToCartButton(product: product),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: 8.0),
            Text(
              product.description,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(color: theme.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
