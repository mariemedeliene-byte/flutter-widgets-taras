import 'package:flutter/material.dart';

import '../models/user.dart';
import '../utils/app_state.dart';
import '../utils/constants.dart';
import '../widgets/profile_widget.dart';

/// Профіль, обране, кошик і перемикач теми.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context, AppState state) async {
    final User? user = state.currentUser;
    if (user == null) {
      return;
    }
    final String? name = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => _EditNameDialog(initial: user.name),
    );
    if (name != null) {
      state.updateUserName(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final User? user = state.currentUser;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.pagePadding),
      children: <Widget>[
        if (user != null)
          ProfileWidget(
            user: user,
            onEditPressed: () => _editName(context, state),
          )
        else
          const Text('Користувач не авторизований'),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Темна тема'),
          value: state.themeMode == ThemeMode.dark,
          onChanged: (_) => state.toggleTheme(),
        ),
        ListTile(
          leading: const Icon(Icons.shopping_cart),
          title: Text('У кошику: ${state.cartItemsCount}'),
          trailing: TextButton(
            onPressed: state.cartItemsCount == 0 ? null : state.clearCart,
            child: const Text('Очистити'),
          ),
        ),
        const Divider(),
        Text('Обране', style: Theme.of(context).textTheme.titleMedium),
        if (state.favoriteProducts.isEmpty)
          const ListTile(title: Text('Поки порожньо')),
        for (final product in state.favoriteProducts)
          ListTile(
            leading: Icon(product.icon),
            title: Text(product.title),
            subtitle: Text(product.priceLabel),
            trailing: IconButton(
              tooltip: 'Прибрати з обраного',
              onPressed: () => state.toggleFavorite(product),
              icon: const Icon(Icons.favorite, color: Colors.red),
            ),
          ),
      ],
    );
  }
}

/// Діалог редагування імені; власник [TextEditingController].
class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.initial});

  final String initial;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final String text = _controller.text.trim();
    if (text.isNotEmpty) {
      Navigator.of(context).pop(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Змінити ім'я"),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(labelText: "Ім'я"),
        onSubmitted: (_) => _submit(),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Скасувати'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Зберегти')),
      ],
    );
  }
}
