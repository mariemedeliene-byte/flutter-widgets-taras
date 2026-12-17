import 'package:flutter/material.dart';

/// Модель товару для каталогу.
@immutable
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
  });

  final int id;
  final String title;
  final String description;
  final double price;
  final IconData icon;

  /// Ціна у форматі «12999 грн».
  String get priceLabel => '${price.toStringAsFixed(0)} грн';

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
