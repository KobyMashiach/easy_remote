import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../energy/domain/usecases/find_meters_usecase.dart';
import '../../../energy/presentation/widgets/energy_summary_card.dart';
import '../../domain/entities/device_kind.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/devices_bloc.dart';
import '../widgets/device_status_text.dart';
import '../widgets/power_button.dart';

/// Plain on/off devices: switches, plugs, fans, anything toggleable.
class SwitchView extends StatelessWidget {
  final HaEntity entity;
  final DeviceKind kind;

  const SwitchView({super.key, required this.entity, required this.kind});

  @override
  Widget build(BuildContext context) {
    final on = entity.isActive;
    final accent = DeviceVisuals.accent(kind, state: entity.state);
    final devices = context.watch<DevicesBloc>().state;
    final meter = meterFor(entity.entityId, devices.entities, devices.settings);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            DeviceVisuals.icon(kind, active: on),
            size: 72,
            color: on ? accent : AppColors.inkTertiary,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(deviceStatusText(entity, kind), style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.lg),
          PowerButton(
            on: on,
            accent: accent,
            size: 120,
            semanticLabel: entity.friendlyName,
            onTap: entity.isAvailable && entity.isToggleable
                ? () => context.read<DevicesBloc>().add(
                    DevicesEvent.toggle(entity.entityId),
                  )
                : null,
          ),
          if (meter != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile,
              ),
              child: EnergySummaryCard(meter: meter),
            ),
          ],
        ],
      ),
    );
  }
}
