import 'package:flutter/material.dart';

import '../models/product.dart';
import '../models/user.dart';

/// Єдине джерело правди для обраного, кошика, користувача й теми.
class AppState extends ChangeNotifier {
  AppState({User? user}) : _currentUser = user;

  final List<Product> _favoriteProducts = <Product>[];
  User? _currentUser;
  int _cartItemsCount = 0;
  ThemeMode _themeMode = ThemeMode.light;

  /// Копія списку: ззовні змінити його не можна.
  List<Product> get favoriteProducts =>
      List<Product>.unmodifiable(_favoriteProducts);
  User? get currentUser => _currentUser;
  int get cartItemsCount => _cartItemsCount;
  ThemeMode get themeMode => _themeMode;

  bool isFavorite(Product product) => _favoriteProducts.contains(product);

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _favoriteProducts.remove(product);
    } else {
      _favoriteProducts.add(product);
    }
    notifyListeners();
  }

  void addToCart(Product product) {
    _cartItemsCount++;
    notifyListeners();
  }

  void clearCart() {
    if (_cartItemsCount == 0) {
      return;
    }
    _cartItemsCount = 0;
    notifyListeners();
  }

  /// Оновлює ім'я користувача; порожнє ім'я - помилка валідації.
  void updateUserName(String name) {
    final user = _currentUser;
    if (user == null) {
      throw StateError('Користувач не авторизований');
    }
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', "Ім'я не може бути порожнім");
    }
    _currentUser = user.copyWith(name: trimmed);
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}

/// Надає [AppState] віджетам нижче по дереву (без сторонніх пакетів).
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope не знайдено в дереві віджетів');
    return scope!.notifier!;
  }
}
