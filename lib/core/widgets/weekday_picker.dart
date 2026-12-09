import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_motion.dart';
import '../constants/app_text_styles.dart';
import '../utils/i18n/strings.g.dart';
import '../utils/weekdays.dart';

/// Seven round day toggles, Sunday first (1 = Monday … 7 = Sunday).
class WeekdayPicker extends StatelessWidget {
  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  const WeekdayPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static String label(int day) => switch (day) {
    1 => t.weekdays.k1,
    2 => t.weekdays.k2,
    3 => t.weekdays.k3,
    4 => t.weekdays.k4,
    5 => t.weekdays.k5,
    6 => t.weekdays.k6,
    _ => t.weekdays.k7,
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final day in weekdayDisplayOrder)
          Semantics(
            selected: selected.contains(day),
            button: true,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                final next = {...selected};
                if (!next.remove(day)) next.add(day);
                onChanged(next);
              },
              child: AnimatedContainer(
                duration: AppMotion.fade(context, AppMotion.quick),
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected.contains(day)
                      ? AppColors.primary
                      : AppColors.surface,
                  border: Border.all(
                    color: selected.contains(day)
                        ? AppColors.primary
                        : AppColors.outline,
                  ),
                ),
                child: Text(
                  label(day),
                  style: AppTextStyles.label.copyWith(
                    color: selected.contains(day)
                        ? Colors.white
                        : AppColors.ink,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
