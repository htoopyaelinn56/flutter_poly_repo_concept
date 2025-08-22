import 'package:cart_ui_module/add_to_cart_button.dart';
import 'package:cart_ui_module/cart_item_button.dart';
import 'package:feature_config_module/feature_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_ui_module/product_detail_page.dart';
import 'package:product_domain_module/product_repository.dart';

class ProductListPage extends ConsumerStatefulWidget {
  const ProductListPage({super.key});

  @override
  ConsumerState<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends ConsumerState<ProductListPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featureConfig = ref.watch(featureConfigProvider);
    final addToCartEnabled = featureConfig.addToCartEnabled;
    final productsListState = ref.watch(productListProvider);
    return Scaffold(
      appBar: AppBar(
        title: AppBar(title: Text('Product List')),
        actions: [if (addToCartEnabled) CartItemButton()],
      ),
      body: productsListState.when(
        data: (products) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemBuilder: (_, index) {
                    final product = products[index];
                    return ListTile(
                      title: Text(product.name),
                      subtitle: Text(product.description),
                      leading: addToCartEnabled
                          ? AddToCartButton(product: product)
                          : null,
                      trailing: Icon(
                        Icons.arrow_forward,
                        color: theme.primaryColor,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailPage(product: product),
                          ),
                        );
                      },
                    );
                  },
                  itemCount: products.length,
                ),
              ),
            ],
          );
        },
        error: (e, st) {
          return Center(child: Text('Error loading products: $e'));
        },
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
