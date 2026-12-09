import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_motion.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';

/// A wrap of selectable pills: modes, fan speeds, durations.
class ChoicePills<T> extends StatelessWidget {
  final List<T> values;
  final Set<T> selected;
  final String Function(T) label;
  final IconData? Function(T)? icon;
  final Color Function(T)? color;
  final ValueChanged<T> onTap;

  const ChoicePills({
    super.key,
    required this.values,
    required this.selected,
    required this.label,
    required this.onTap,
    this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.base,
      runSpacing: AppSpacing.base,
      children: [
        for (final value in values)
          _Pill(
            label: label(value),
            icon: icon?.call(value),
            accent: color?.call(value) ?? AppColors.primary,
            selected: selected.contains(value),
            onTap: () {
              HapticFeedback.selectionClick();
              onTap(value);
            },
          ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  const _Pill({
    required this.label,
    required this.icon,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = selected ? Colors.white : AppColors.ink;
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.fade(context, AppMotion.quick),
          curve: AppMotion.easeOut,
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutter,
            vertical: AppSpacing.base + 2,
          ),
          decoration: BoxDecoration(
            color: selected ? accent : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.full),
            border: Border.all(color: selected ? accent : AppColors.outline),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: selected ? Colors.white : accent),
                const SizedBox(width: AppSpacing.xs + 2),
              ],
              Text(label, style: AppTextStyles.label.copyWith(color: ink)),
            ],
          ),
        ),
      ),
    );
  }
}
