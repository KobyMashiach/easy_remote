import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import '../energy_format.dart';

/// Consumption per hour, day or month, as plain bars. Long-press a bar for
/// its value.
class EnergyBars extends StatelessWidget {
  final List<EnergyBucket> buckets;
  final EnergyResolution resolution;
  final double height;

  const EnergyBars({
    super.key,
    required this.buckets,
    required this.resolution,
    this.height = 140,
  });

  String _label(DateTime start) => switch (resolution) {
    EnergyResolution.hour => '${start.hour}',
    EnergyResolution.day => '${start.day}',
    EnergyResolution.month => '${start.month}',
  };

  /// Every bar is labelled when there are few; otherwise every few.
  bool _labelled(int i) => switch (resolution) {
    EnergyResolution.hour => i % 6 == 0,
    EnergyResolution.day => buckets.length <= 7 || i % 5 == 0,
    EnergyResolution.month => true,
  };

  @override
  Widget build(BuildContext context) {
    final max = buckets.fold<double>(0, (m, b) => b.kwh > m ? b.kwh : m);
    // Time runs left to right, as on every chart, even in Hebrew.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          SizedBox(
            height: height,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final b in buckets)
                  Expanded(
                    child: Tooltip(
                      message:
                          '${_label(b.start)} · ${formatKwh(b.kwh)} ${t.energy.kwh}',
                      triggerMode: TooltipTriggerMode.tap,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: buckets.length > 20 ? 1 : 3,
                        ),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: max == 0 ? 0 : b.kwh / max),
                          duration: const Duration(milliseconds: 320),
                          curve: Curves.easeOutCubic,
                          builder: (context, f, _) => Container(
                            height: b.kwh > 0 ? (height * f).clamp(3, height) : 3,
                            decoration: BoxDecoration(
                              color: b.kwh > 0
                                  ? AppColors.heat
                                  : AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              for (final (i, b) in buckets.indexed)
                Expanded(
                  child: _labelled(i)
                      ? Text(
                          _label(b.start),
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.visible,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.inkTertiary,
                            fontSize: 10,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
