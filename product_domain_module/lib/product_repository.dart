import 'package:product_domain_module/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductRepository {
  Future<List<Product>> fetchProduct() async {
    const products = <Product>[
      Product(
        name: 'Apple iPhone 14',
        description: 'Latest smartphone with advanced camera and display.',
        price: 799.99,
      ),
      Product(
        name: 'Samsung Galaxy S23',
        description: 'Flagship Android phone with powerful performance.',
        price: 749.99,
      ),
      Product(
        name: 'Sony WH-1000XM5 Headphones',
        description: 'Noise-cancelling wireless headphones.',
        price: 349.99,
      ),
      Product(
        name: 'Dell XPS 13 Laptop',
        description: 'Compact and powerful ultrabook for professionals.',
        price: 1199.00,
      ),
      Product(
        name: 'Apple MacBook Air M2',
        description: 'Lightweight laptop with Apple Silicon.',
        price: 1099.00,
      ),
      Product(
        name: 'Logitech MX Master 3 Mouse',
        description: 'Ergonomic wireless mouse for productivity.',
        price: 99.99,
      ),
      Product(
        name: 'Amazon Echo Dot (5th Gen)',
        description: 'Smart speaker with Alexa voice assistant.',
        price: 49.99,
      ),
      Product(
        name: 'Nintendo Switch OLED',
        description: 'Versatile gaming console with vibrant display.',
        price: 349.99,
      ),
      Product(
        name: 'Canon EOS R10 Camera',
        description: 'Mirrorless camera for photography enthusiasts.',
        price: 979.00,
      ),
      Product(
        name: 'Fitbit Charge 5',
        description: 'Advanced fitness tracker with health monitoring.',
        price: 149.95,
      ),
      Product(
        name: 'Instant Pot Duo 7-in-1',
        description: 'Multi-use programmable pressure cooker.',
        price: 89.99,
      ),
      Product(
        name: 'Samsung 55" QLED TV',
        description: '4K smart TV with stunning picture quality.',
        price: 699.99,
      ),
      Product(
        name: 'Bose SoundLink Revolve+',
        description: 'Portable Bluetooth speaker with deep bass.',
        price: 229.00,
      ),
      Product(
        name: 'GoPro HERO11 Black',
        description: 'Action camera for adventure and sports.',
        price: 399.99,
      ),
      Product(
        name: 'Kindle Paperwhite',
        description: 'Waterproof e-reader with high-resolution display.',
        price: 139.99,
      ),
    ];
    await Future.delayed(const Duration(seconds: 1));
    return products;
  }
}

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final productListProvider = FutureProvider.autoDispose<List<Product>>((ref) {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchProduct();
});