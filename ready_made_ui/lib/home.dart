import 'package:flutter/material.dart';
import 'package:product_ui_module/product_list_page.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.withAddToCartFeature});

  final bool withAddToCartFeature;

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: ProductListPage(),
      ),
    );
  }
}
