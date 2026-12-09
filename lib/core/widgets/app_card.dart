import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_motion.dart';
import '../constants/app_shadows.dart';
import '../constants/app_spacing.dart';

/// The white elevated card every surface is made of. When tappable it sinks
/// a little under the finger, on touch-down.
class AppCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry padding;
  final Color color;
  final double radius;
  final List<BoxShadow>? shadows;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.padding = const EdgeInsets.all(AppSpacing.gutter),
    this.color = AppColors.surface,
    this.radius = AppRadius.card,
    this.shadows,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null || widget.onLongPress != null;
    final card = AnimatedContainer(
      duration: AppMotion.fade(context, AppMotion.quick),
      curve: AppMotion.easeOut,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(widget.radius),
        boxShadow: widget.shadows ?? AppShadows.card,
      ),
      child: widget.child,
    );
    if (!interactive) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: AppMotion.move(context, AppMotion.press),
        curve: AppMotion.easeOut,
        child: card,
      ),
    );
  }
}
