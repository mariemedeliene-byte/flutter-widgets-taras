import 'package:flutter/material.dart';

import '../models/user.dart';
import '../utils/constants.dart';

/// Профіль користувача: аватар, ім'я, email.
///
/// [isCompact] - один рядок; інакше - розгорнута картка, яка на широкому
/// екрані розкладається горизонтально.
class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
    required this.user,
    this.onEditPressed,
    this.isCompact = false,
  });

  final User user;
  final VoidCallback? onEditPressed;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isCompact ? 8 : AppConstants.pagePadding),
        child: isCompact ? _buildCompact(context) : _buildExpanded(context),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, double radius) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      child: Text(user.initials, style: TextStyle(fontSize: radius * 0.8)),
    );
  }

  Widget _buildEditButton() {
    return IconButton(
      tooltip: 'Редагувати',
      onPressed: onEditPressed,
      icon: const Icon(Icons.edit),
    );
  }

  Widget _buildCompact(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Row(
      children: <Widget>[
        _buildAvatar(context, 18),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            user.name,
            style: text.titleSmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (onEditPressed != null) _buildEditButton(),
      ],
    );
  }

  Widget _buildExpanded(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide = constraints.maxWidth >= 400;
        final Widget info = Column(
          crossAxisAlignment:
              wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: <Widget>[
            Text(user.name, style: text.titleLarge),
            const SizedBox(height: 4),
            Text(user.email, style: text.bodyMedium),
          ],
        );
        if (wide) {
          return Row(
            children: <Widget>[
              _buildAvatar(context, 36),
              const SizedBox(width: 16),
              Expanded(child: info),
              if (onEditPressed != null) _buildEditButton(),
            ],
          );
        }
        return Column(
          children: <Widget>[
            _buildAvatar(context, 36),
            const SizedBox(height: 12),
            info,
            if (onEditPressed != null) _buildEditButton(),
          ],
        );
      },
    );
  }
}
