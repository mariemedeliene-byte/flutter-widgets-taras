import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../utils/constants.dart';

/// Інтерактивна картка товару.
///
/// Стан обраного належить [AppState], тому картка отримує [isFavorite]
/// ззовні й повідомляє про дії через колбеки. Внутрішній стан - лише
/// анімація натискання.
class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.onAddToCart,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onAddToCart;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  void _showDetails() {
    final Product product = widget.product;
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          icon: Icon(product.icon, size: 40),
          title: Text(product.title),
          content: Text('${product.description}\n\nЦіна: ${product.priceLabel}'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Закрити'),
            ),
          ],
        );
      },
    );
  }

  /// Діалог у стилі iOS (Cupertino) - довге натискання на картку.
  void _showCupertinoDetails() {
    final Product product = widget.product;
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: Text(product.title),
          content: Text('Ціна: ${product.priceLabel}'),
          actions: <Widget>[
            CupertinoDialogAction(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Product product = widget.product;
    final ThemeData theme = Theme.of(context);

    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1,
        duration: AppConstants.shortAnimation,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _showDetails,
            onLongPress: _showCupertinoDetails,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Icon(product.icon,
                          size: 36, color: theme.colorScheme.primary),
                      const Spacer(),
                      IconButton(
                        tooltip: 'В обране',
                        onPressed: widget.onFavoriteToggle,
                        icon: AnimatedSwitcher(
                          duration: AppConstants.defaultAnimation,
                          transitionBuilder: (Widget child, Animation<double> a) =>
                              ScaleTransition(scale: a, child: child),
                          child: Icon(
                            widget.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            key: ValueKey<bool>(widget.isFavorite),
                            color: widget.isFavorite ? Colors.red : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    product.title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      product.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          product.priceLabel,
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'У кошик',
                        onPressed: widget.onAddToCart,
                        icon: const Icon(Icons.add_shopping_cart),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
