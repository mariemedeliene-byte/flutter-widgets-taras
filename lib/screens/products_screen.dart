import 'package:flutter/material.dart';

import '../data/products.dart';
import '../models/product.dart';
import '../utils/app_state.dart';
import '../utils/constants.dart';
import '../widgets/product_card.dart';

/// Каталог товарів: на вузькому екрані - список, на широкому - сітка.
class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    Widget cardFor(Product product) {
      return ProductCard(
        key: ValueKey<int>(product.id),
        product: product,
        isFavorite: state.isFavorite(product),
        onFavoriteToggle: () => state.toggleFavorite(product),
        onAddToCart: () {
          state.addToCart(product);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text('"${product.title}" додано в кошик')),
            );
        },
      );
    }

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= AppConstants.wideBreakpoint) {
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 300,
              mainAxisExtent: 210,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: sampleProducts.length,
            itemBuilder: (BuildContext context, int index) =>
                cardFor(sampleProducts[index]),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          itemCount: sampleProducts.length,
          itemBuilder: (BuildContext context, int index) => SizedBox(
            height: 210,
            child: cardFor(sampleProducts[index]),
          ),
        );
      },
    );
  }
}
