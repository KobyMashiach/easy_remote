import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/sensor_format.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../energy/domain/usecases/find_meters_usecase.dart';
import '../../../energy/presentation/widgets/energy_summary_card.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/boiler_bloc.dart';
import '../bloc/devices_bloc.dart'
    show DevicesBloc, DevicesEvent, DevicesStateX;
import '../widgets/power_button.dart';
import '../widgets/radial_ring.dart';

/// The boiler's main view: a ring that empties as the server-side timer
/// runs down, the countdown in its centre, live draw above it, and four
/// presets that turn it on with an auto-off.
class BoilerView extends StatefulWidget {
  final HaEntity entity;

  const BoilerView({super.key, required this.entity});

  static const presets = [30, 60, 90, 120];

  @override
  State<BoilerView> createState() => _BoilerViewState();
}

class _BoilerViewState extends State<BoilerView> {
  Timer? _ticker;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.entity;
    final on = entity.isActive;
    final devices = context.watch<DevicesBloc>().state;
    final settings = devices.settings[entity.entityId];
    final current = settings?.currentSensorId == null
        ? null
        : devices.entity(settings!.currentSensorId!);
    final power = settings?.powerSensorId == null
        ? null
        : devices.entity(settings!.powerSensorId!);
    final meter = meterFor(entity.entityId, devices.entities, devices.settings);

    return BlocConsumer<BoilerBloc, BoilerState>(
      listener: (context, state) {
        if (state case ErrorMessage(:final error)) {
          showAppSnack(
            context,
            error.contains('notSupported')
                ? t.backend.timerUnsupported
                : t.common.error(message: error),
          );
        }
      },
      builder: (context, state) {
        // A countdown on the device (Smart Life) follows the device's own
        // state, whoever started it; otherwise the server-side auto-off.
        final timer = on
            ? (AutoOffState.fromAttributes(entity.attributes) ?? state.timer)
            : null;
        final running = timer != null && timer.endsAt.isAfter(_now);
        final remaining = running ? timer.remaining(_now) : Duration.zero;
        final busy = state is Loading;
        final runningPreset = running ? timer.duration.inMinutes : null;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.base,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
          children: [
            if (current != null || power != null)
              Row(
                children: [
                  if (current != null)
                    Expanded(
                      child: _Telemetry(
                        icon: Icons.bolt_rounded,
                        label: t.boiler.current,
                        value: formatElectrical(
                          current.state,
                          current.attributes['unit_of_measurement'] as String?,
                        ),
                      ),
                    ),
                  if (current != null && power != null)
                    const SizedBox(width: AppSpacing.sm),
                  if (power != null)
                    Expanded(
                      child: _Telemetry(
                        icon: Icons.electric_meter_rounded,
                        label: t.boiler.power,
                        value: formatElectrical(
                          power.state,
                          power.attributes['unit_of_measurement'] as String?,
                        ),
                      ),
                    ),
                ],
              ),
            if (meter != null) ...[
              const SizedBox(height: AppSpacing.sm),
              EnergySummaryCard(meter: meter),
            ],
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: RadialRing(
                fraction: running ? timer.fraction(_now) : (on ? 1 : 0),
                color: AppColors.heat,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      running
                          ? t.boiler.remaining
                          : (on ? t.boiler.onNoTimer : t.boiler.off),
                      style: AppTextStyles.bodySecondary,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Semantics(
                      liveRegion: false,
                      label: formatCountdown(remaining),
                      child: Text(
                        formatCountdown(remaining),
                        textDirection: TextDirection.ltr,
                        style: AppTextStyles.display.copyWith(
                          color: running
                              ? AppColors.ink
                              : AppColors.inkTertiary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: (on ? AppColors.heat : AppColors.inkTertiary)
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Text(
                        on ? t.boiler.running : t.boiler.off,
                        style: AppTextStyles.labelSm.copyWith(
                          color: on ? AppColors.heat : AppColors.inkSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: PowerButton(
                on: on,
                accent: AppColors.heat,
                semanticLabel: on ? t.boiler.stop : t.boiler.turnOn,
                onTap: busy || !entity.isAvailable
                    ? null
                    : () {
                        if (on) {
                          context.read<BoilerBloc>().add(
                            const BoilerEvent.stop(),
                          );
                        } else {
                          context.read<DevicesBloc>().add(
                            DevicesEvent.toggle(entity.entityId),
                          );
                        }
                      },
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: ChoicePills<int>(
                values: BoilerView.presets,
                selected: {?runningPreset},
                color: (_) => AppColors.heat,
                label: (m) => '${m}M',
                onTap: (m) {
                  if (busy || !entity.isAvailable) return;
                  context.read<BoilerBloc>().add(BoilerEvent.startPreset(m));
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Telemetry extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Telemetry({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, color: AppColors.heat, size: 20),
          const SizedBox(width: AppSpacing.base),
          Expanded(child: Text(label, style: AppTextStyles.labelSm)),
          Text(
            value,
            style: AppTextStyles.label,
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}
