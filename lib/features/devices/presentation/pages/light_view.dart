import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/capabilities.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/devices_bloc.dart';
import '../widgets/power_button.dart';

/// Lights: a toggle, plus brightness and white-tone sliders only when the
/// light's colour modes include them.
class LightView extends StatefulWidget {
  final HaEntity entity;

  const LightView({super.key, required this.entity});

  @override
  State<LightView> createState() => _LightViewState();
}

class _LightViewState extends State<LightView> {
  double? _brightness;
  double? _kelvin;

  void _turnOn(Map<String, dynamic> data) {
    context.read<DevicesBloc>().add(
      DevicesEvent.callService(
        domain: 'light',
        service: 'turn_on',
        entityId: widget.entity.entityId,
        data: data,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.entity;
    final caps = LightCapabilities.of(entity);
    final on = entity.isActive;
    final brightness =
        _brightness ??
        (LightCapabilities.brightnessPercent(entity) ?? 0).toDouble();
    final kelvin =
        (_kelvin ??
                entity.numberAttribute('color_temp_kelvin') ??
                ((caps.minKelvin + caps.maxKelvin) / 2))
            .clamp(caps.minKelvin.toDouble(), caps.maxKelvin.toDouble())
            .toDouble();
    final glow = Color.lerp(
      const Color(0xFFFFB45A),
      const Color(0xFFDDEBFF),
      (kelvin - caps.minKelvin) /
          (caps.maxKelvin - caps.minKelvin).clamp(1, double.infinity),
    )!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      children: [
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: on
                  ? glow.withValues(alpha: 0.25 + brightness / 100 * 0.5)
                  : AppColors.surfaceMuted,
            ),
            child: Icon(
              on ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded,
              size: 88,
              color: on ? AppColors.warning : AppColors.inkTertiary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: PowerButton(
            on: on,
            accent: AppColors.warning,
            semanticLabel: on ? t.common.off : t.common.on,
            onTap: entity.isAvailable
                ? () => context.read<DevicesBloc>().add(
                    DevicesEvent.toggle(entity.entityId),
                  )
                : null,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (caps.brightness)
          _SliderCard(
            icon: Icons.brightness_6_rounded,
            label: t.light.brightness,
            valueLabel: '${brightness.round()}%',
            child: Slider(
              value: brightness.clamp(1, 100),
              min: 1,
              max: 100,
              activeColor: AppColors.warning,
              label: '${brightness.round()}%',
              onChanged: (v) => setState(() => _brightness = v),
              onChangeEnd: (v) {
                _turnOn({'brightness_pct': v.round()});
                _brightness = null;
              },
            ),
          ),
        if (caps.colorTemp) ...[
          const SizedBox(height: AppSpacing.sm),
          _SliderCard(
            icon: Icons.thermostat_auto_rounded,
            label: t.light.colorTemp,
            valueLabel: '${kelvin.round()}K',
            child: Column(
              children: [
                Slider(
                  value: kelvin,
                  min: caps.minKelvin.toDouble(),
                  max: caps.maxKelvin.toDouble(),
                  activeColor: glow,
                  onChanged: (v) => setState(() => _kelvin = v),
                  onChangeEnd: (v) {
                    _turnOn({'color_temp_kelvin': v.round()});
                    _kelvin = null;
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutter,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(t.light.warm, style: AppTextStyles.labelSm),
                      Text(t.light.cold, style: AppTextStyles.labelSm),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SliderCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String valueLabel;
  final Widget child;

  const _SliderCard({
    required this.icon,
    required this.label,
    required this.valueLabel,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppColors.inkSecondary),
                const SizedBox(width: AppSpacing.base),
                Text(label, style: AppTextStyles.label),
                const Spacer(),
                Text(
                  valueLabel,
                  style: AppTextStyles.label,
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}
