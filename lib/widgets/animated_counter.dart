import 'package:flutter/material.dart';

/// Лічильник з анімаціями: масштаб при зміні, колір на максимумі
/// та плавний індикатор прогресу.
class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
  });

  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue.clamp(0, widget.maxValue);
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1, end: 1.3)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1.3, end: 1)
            .chain(CurveTween(curve: Curves.bounceOut)),
        weight: 60,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _change(int delta) {
    final int next = (_value + delta).clamp(0, widget.maxValue);
    if (next == _value) {
      return;
    }
    setState(() => _value = next);
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isMax = _value >= widget.maxValue;
    final Color color = isMax
        ? Colors.green
        : (widget.primaryColor ?? theme.colorScheme.primary);
    final double progress =
        widget.maxValue == 0 ? 0 : _value / widget.maxValue;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ScaleTransition(
          scale: _scale,
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(end: color),
            duration: widget.animationDuration,
            builder: (BuildContext context, Color? animated, Widget? child) {
              return Text(
                '$_value',
                style: theme.textTheme.displayMedium?.copyWith(color: animated),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 200,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(end: progress),
            duration: widget.animationDuration,
            builder: (BuildContext context, double value, Widget? child) {
              return LinearProgressIndicator(value: value, color: color);
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            IconButton.filledTonal(
              tooltip: 'Зменшити',
              onPressed: _value > 0 ? () => _change(-1) : null,
              icon: const Icon(Icons.remove),
            ),
            const SizedBox(width: 16),
            IconButton.filled(
              tooltip: 'Збільшити',
              onPressed: isMax ? null : () => _change(1),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        Text('Максимум: ${widget.maxValue}'),
      ],
    );
  }
}
