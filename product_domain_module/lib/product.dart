class Product {
  final String name;
  final String description;
  final double price;

  const Product({
    required this.name,
    required this.description,
    required this.price,
  });

  @override
  String toString() {
    return 'Product(name: $name, description: $description, price: $price)';
  }
}