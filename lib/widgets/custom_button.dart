import 'package:flutter/material.dart';

enum CustomButtonStyle { primary, secondary, danger, outline }

/// Універсальна кнопка з кількома стилями, іконкою та станом завантаження.
///
/// Приклад:
/// ```dart
/// CustomButton(
///   text: 'Зберегти',
///   style: CustomButtonStyle.primary,
///   onPressed: () {},
/// )
/// ```
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = CustomButtonStyle.primary,
    this.icon,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final CustomButtonStyle style;
  final Widget? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    // Під час завантаження кнопка неактивна.
    final VoidCallback? handler = isLoading ? null : onPressed;
    final Widget content = _buildContent();

    switch (style) {
      case CustomButtonStyle.primary:
        return FilledButton(onPressed: handler, child: content);
      case CustomButtonStyle.secondary:
        return FilledButton.tonal(onPressed: handler, child: content);
      case CustomButtonStyle.danger:
        return FilledButton(
          onPressed: handler,
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          child: content,
        );
      case CustomButtonStyle.outline:
        return OutlinedButton(onPressed: handler, child: content);
    }
  }

  Widget _buildContent() {
    if (isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (icon != null) ...<Widget>[icon!, const SizedBox(width: 8)],
        Text(text),
      ],
    );
  }
}
