import '../../../../core/backend/active_backend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../timers/presentation/modal_bottom_sheet/timer_sheet.dart';
import '../../domain/entities/device_kind.dart';
import '../bloc/boiler_bloc.dart';
import '../bloc/devices_bloc.dart'
    show DevicesBloc, DevicesState, DevicesStateX;
import '../widgets/device_settings_sheet.dart';
import '../widgets/device_status_text.dart';
import 'boiler_view.dart';
import 'climate_view.dart';
import 'cover_view.dart';
import 'light_view.dart';
import 'switch_view.dart';

/// One device's controls, chosen by what kind of device it is. The timer
/// and settings live behind the top-bar icons so the main view stays clean.
class DeviceControlPage extends StatelessWidget {
  final String entityId;

  const DeviceControlPage({super.key, required this.entityId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BoilerBloc.fromContext(context, entityId)
            ..add(const BoilerEvent.init()),
      child: BlocBuilder<DevicesBloc, DevicesState>(
        buildWhen: (previous, current) =>
            previous.entity(entityId) != current.entity(entityId) ||
            previous.settings[entityId] != current.settings[entityId],
        builder: (context, state) {
          final entity = state.entity(entityId);
          final kind = state.kindOf(entityId);
          return Scaffold(
            appBar: AppBar(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entity?.friendlyName ?? entityId,
                    style: AppTextStyles.title,
                  ),
                  Text(deviceKindLabel(kind), style: AppTextStyles.labelSm),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: t.nav.home,
                  icon: const Icon(Icons.home_rounded),
                  onPressed: () => context.go(Routing.home),
                ),
                if (entity != null &&
                    entity.isToggleable &&
                    ActiveBackend.canSchedule(
                      entity.attributes['tuya_category'],
                    ))
                  IconButton(
                    tooltip: t.device.timer,
                    icon: const Icon(Icons.timer_outlined),
                    onPressed: () => showTimerSheet(
                      context,
                      entityId: entityId,
                      deviceName: entity.friendlyName,
                    ),
                  ),
                IconButton(
                  tooltip: t.device.settings,
                  icon: const Icon(Icons.tune_rounded),
                  onPressed: () => showDeviceSettingsSheet(context, entityId),
                ),
              ],
            ),
            body: entity == null
                ? Center(
                    child: EmptyState(
                      icon: Icons.cloud_off_rounded,
                      title: t.common.unavailable,
                      subtitle: entityId,
                    ),
                  )
                : BlocListener<DevicesBloc, DevicesState>(
                    listenWhen: (_, current) => current is ErrorMessage,
                    listener: (context, state) {
                      if (state case ErrorMessage(:final error)) {
                        showAppSnack(
                          context,
                          error.contains('notSupported') &&
                                  error.contains(': ir')
                              ? t.backend.irMissing
                              : t.common.error(message: error),
                        );
                      }
                    },
                    child: BlocListener<DevicesBloc, DevicesState>(
                      listenWhen: (previous, current) =>
                          (previous.entity(entityId)?.isActive ?? false) &&
                          !(current.entity(entityId)?.isActive ?? true),
                      listener: (context, _) => context.read<BoilerBloc>().add(
                        const BoilerEvent.turnedOff(),
                      ),
                      child: ColoredBox(
                        color: AppColors.background,
                        child: switch (kind) {
                          DeviceKind.boiler => BoilerView(entity: entity),
                          DeviceKind.climate => ClimateView(entity: entity),
                          DeviceKind.light when entity.domain == 'light' =>
                            LightView(entity: entity),
                          DeviceKind.cover when entity.domain == 'cover' =>
                            CoverView(entity: entity),
                          _ => SwitchView(entity: entity, kind: kind),
                        },
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
