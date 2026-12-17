import 'package:flutter/material.dart';

import '../models/user.dart';
import '../utils/app_state.dart';
import '../utils/constants.dart';
import '../widgets/animated_counter.dart';
import '../widgets/custom_button.dart';
import '../widgets/profile_widget.dart';
import 'products_screen.dart';
import 'profile_screen.dart';

/// Головний екран: навігація між showcase, каталогом і профілем.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _titles = <String>[
    'Компоненти',
    'Каталог',
    'Профіль',
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final int cart = state.cartItemsCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: IndexedStack(
        index: _index,
        children: const <Widget>[
          _ShowcaseTab(),
          ProductsScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int i) => setState(() => _index = i),
        destinations: <Widget>[
          const NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
            label: 'Компоненти',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cart > 0,
              label: Text('$cart'),
              child: const Icon(Icons.storefront_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cart > 0,
              label: Text('$cart'),
              child: const Icon(Icons.storefront),
            ),
            label: 'Каталог',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профіль',
          ),
        ],
      ),
    );
  }
}

/// Showcase з інтерактивним керуванням параметрами віджетів.
class _ShowcaseTab extends StatefulWidget {
  const _ShowcaseTab();

  @override
  State<_ShowcaseTab> createState() => _ShowcaseTabState();
}

class _ShowcaseTabState extends State<_ShowcaseTab> {
  CustomButtonStyle _style = CustomButtonStyle.primary;
  bool _loading = false;
  bool _withIcon = true;
  bool _compact = false;

  Future<void> _simulateLoading() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final User? user = AppScope.of(context).currentUser;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.pagePadding),
      children: <Widget>[
        Text('CustomButton', style: text.titleLarge),
        const SizedBox(height: 8),
        // Інтерактивні контролі для зміни параметрів кнопки.
        DropdownButton<CustomButtonStyle>(
          value: _style,
          items: <DropdownMenuItem<CustomButtonStyle>>[
            for (final s in CustomButtonStyle.values)
              DropdownMenuItem<CustomButtonStyle>(value: s, child: Text(s.name)),
          ],
          onChanged: (CustomButtonStyle? s) {
            if (s != null) {
              setState(() => _style = s);
            }
          },
        ),
        SwitchListTile(
          title: const Text('Іконка'),
          value: _withIcon,
          onChanged: (bool v) => setState(() => _withIcon = v),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: CustomButton(
            text: 'Натисни мене',
            style: _style,
            isLoading: _loading,
            icon: _withIcon ? const Icon(Icons.touch_app) : null,
            onPressed: _simulateLoading,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: <Widget>[
            for (final s in CustomButtonStyle.values)
              CustomButton(text: s.name, style: s, onPressed: () {}),
          ],
        ),
        const Divider(height: 32),
        Text('AnimatedCounter', style: text.titleLarge),
        const SizedBox(height: 8),
        const Center(child: AnimatedCounter(maxValue: 10)),
        const Divider(height: 32),
        Text('ProfileWidget', style: text.titleLarge),
        SwitchListTile(
          title: const Text('Компактний режим'),
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
        ),
        if (user != null) ProfileWidget(user: user, isCompact: _compact),
      ],
    );
  }
}
