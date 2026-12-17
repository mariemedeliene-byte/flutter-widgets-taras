import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr05_widgets/data/products.dart';
import 'package:pr05_widgets/models/user.dart';
import 'package:pr05_widgets/utils/app_state.dart';

void main() {
  group('AppState', () {
    late AppState state;
    var notifications = 0;

    setUp(() {
      state = AppState(
        user: const User(id: '1', name: 'Денис Тарас', email: 'a@b.c'),
      );
      notifications = 0;
      state.addListener(() => notifications++);
    });

    tearDown(() => state.dispose());

    test('toggleFavorite adds and removes product', () {
      final product = sampleProducts.first;
      state.toggleFavorite(product);
      expect(state.isFavorite(product), isTrue);
      state.toggleFavorite(product);
      expect(state.isFavorite(product), isFalse);
      expect(notifications, 2);
    });

    test('favoriteProducts is unmodifiable', () {
      expect(() => state.favoriteProducts.add(sampleProducts.first),
          throwsUnsupportedError);
    });

    test('addToCart increments and clearCart resets', () {
      state.addToCart(sampleProducts.first);
      state.addToCart(sampleProducts.last);
      expect(state.cartItemsCount, 2);
      state.clearCart();
      expect(state.cartItemsCount, 0);
    });

    test('updateUserName validates input', () {
      state.updateUserName('  Іван Петренко ');
      expect(state.currentUser!.name, 'Іван Петренко');
      expect(() => state.updateUserName('   '), throwsArgumentError);
    });

    test('toggleTheme switches between light and dark', () {
      expect(state.themeMode, ThemeMode.light);
      state.toggleTheme();
      expect(state.themeMode, ThemeMode.dark);
    });

    test('User.initials uses first two words', () {
      expect(state.currentUser!.initials, 'ДТ');
    });
  });
}
