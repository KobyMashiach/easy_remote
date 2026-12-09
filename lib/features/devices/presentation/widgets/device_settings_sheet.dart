import '../../../../core/backend/active_backend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/sensor_format.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../timers/presentation/modal_bottom_sheet/timer_sheet.dart';
import '../../data/models/device_settings_model.dart';
import '../../domain/entities/device_kind.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/boiler_bloc.dart';
import '../bloc/devices_bloc.dart'
    show DevicesBloc, DevicesEvent, DevicesState, DevicesStateX;
import 'device_status_text.dart';

Future<void> showDeviceSettingsSheet(BuildContext context, String entityId) {
  final boiler = context.read<BoilerBloc>()
    ..add(const BoilerEvent.loadHistory());
  return showAppSheet<void>(
    context,
    title: t.device.settings,
    expand: true,
    builder: (_) => BlocProvider.value(
      value: boiler,
      child: _DeviceSettings(entityId: entityId),
    ),
  );
}

/// Which kinds a device may be shown as, by domain: a `switch` may be a
/// boiler, a plug or a light; other domains keep their own kind.
List<DeviceKind> _kindChoices(String domain) => switch (domain) {
  'switch' || 'input_boolean' => const [
    DeviceKind.switcher,
    DeviceKind.boiler,
    DeviceKind.plug,
    DeviceKind.light,
    DeviceKind.fan,
  ],
  'water_heater' => const [DeviceKind.boiler],
  _ => const [],
};

class _DeviceSettings extends StatelessWidget {
  final String entityId;

  const _DeviceSettings({required this.entityId});

  Future<void> _pickSensor(
    BuildContext context,
    DevicesState state,
    Set<String> units,
    DeviceSettingsModel settings,
    DeviceSettingsModel Function(String?) update,
  ) async {
    final sensors = state.sensorsWithUnit(units);
    final picked = await showAppSheet<String>(
      context,
      expand: true,
      builder: (context) => ListView(
        children: [
          ListTile(
            title: Text(t.common.none),
            onTap: () => Navigator.pop(context, ''),
          ),
          for (final s in sensors)
            ListTile(
              title: Text(s.friendlyName),
              subtitle: Text(
                s.entityId,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.start,
              ),
              trailing: Text(
                formatElectrical(
                  s.state,
                  s.attributes['unit_of_measurement'] as String?,
                ),
              ),
              onTap: () => Navigator.pop(context, s.entityId),
            ),
        ],
      ),
    );
    if (picked == null || !context.mounted) return;
    context.read<DevicesBloc>().add(
      DevicesEvent.saveSettings(update(picked.isEmpty ? null : picked)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DevicesBloc>().state;
    final entity = state.entity(entityId);
    final kind = state.kindOf(entityId);
    final settings =
        state.settings[entityId] ?? DeviceSettingsModel(entityId: entityId);
    final choices = _kindChoices(entityId.split('.').first);
    final isBoiler = kind == DeviceKind.boiler;

    String sensorName(String? id) =>
        id == null ? t.common.none : (state.entity(id)?.friendlyName ?? id);

    // Smart Life finds a device's consumption itself; Home Assistant keeps
    // it in a separate sensor the user links here.
    final linkEnergy =
        !ActiveBackend.isTuya && (entity?.isToggleable ?? false);
    Widget energyTile() => ListTile(
      leading: const Icon(Icons.insights_rounded, color: AppColors.heat),
      title: Text(t.boiler.energySensor, style: AppTextStyles.labelSm),
      subtitle: Text(
        sensorName(settings.energySensorId),
        style: AppTextStyles.body,
      ),
      onTap: () => _pickSensor(
        context,
        state,
        {'kWh', 'Wh'},
        settings,
        (id) => settings.copyWith(energySensorId: id),
      ),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.xl,
      ),
      children: [
        if (choices.length > 1) ...[
          SectionLabel(t.device.displayAs),
          ChoicePills<DeviceKind>(
            values: choices,
            selected: {kind},
            label: deviceKindLabel,
            onTap: (k) => context.read<DevicesBloc>().add(
              DevicesEvent.saveSettings(settings.copyWith(kind: k.name)),
            ),
          ),
        ],
        if (entity != null &&
            entity.isToggleable &&
            ActiveBackend.canSchedule(entity.attributes['tuya_category'])) ...[
          SectionLabel(t.boiler.schedules),
          AppCard(
            onTap: () => showTimerSheet(
              context,
              entityId: entityId,
              deviceName: entity.friendlyName,
            ),
            child: Row(
              children: [
                const Icon(Icons.schedule_rounded, color: AppColors.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(t.timers.title, style: AppTextStyles.label),
                ),
                const Icon(
                  Icons.chevron_left_rounded,
                  color: AppColors.inkTertiary,
                ),
              ],
            ),
          ),
        ],
        if (isBoiler) ...[
          SectionLabel(t.boiler.linkSensors),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.bolt_rounded,
                    color: AppColors.heat,
                  ),
                  title: Text(
                    t.boiler.currentSensor,
                    style: AppTextStyles.labelSm,
                  ),
                  subtitle: Text(
                    sensorName(settings.currentSensorId),
                    style: AppTextStyles.body,
                  ),
                  onTap: () => _pickSensor(
                    context,
                    state,
                    {'A', 'mA'},
                    settings,
                    (id) => settings.copyWith(currentSensorId: id),
                  ),
                ),
                const Divider(indent: 56),
                ListTile(
                  leading: const Icon(
                    Icons.electric_meter_rounded,
                    color: AppColors.heat,
                  ),
                  title: Text(
                    t.boiler.powerSensor,
                    style: AppTextStyles.labelSm,
                  ),
                  subtitle: Text(
                    sensorName(settings.powerSensorId),
                    style: AppTextStyles.body,
                  ),
                  onTap: () => _pickSensor(
                    context,
                    state,
                    {'W', 'kW'},
                    settings,
                    (id) => settings.copyWith(powerSensorId: id),
                  ),
                ),
                if (linkEnergy) ...[
                  const Divider(indent: 56),
                  energyTile(),
                ],
              ],
            ),
          ),
        ] else if (linkEnergy) ...[
          SectionLabel(t.boiler.linkSensors),
          AppCard(padding: EdgeInsets.zero, child: energyTile()),
        ],
        SectionLabel(t.boiler.history),
        _History(entity: entity, kind: kind),
      ],
    );
  }
}

class _History extends StatelessWidget {
  final HaEntity? entity;
  final DeviceKind kind;

  const _History({required this.entity, required this.kind});

  String _duration(Duration d) => d.inHours > 0
      ? '${d.inHours}:${(d.inMinutes % 60).toString().padLeft(2, '0')}'
      : t.common.minutesShort(n: d.inMinutes);

  @override
  Widget build(BuildContext context) {
    final periods = context
        .watch<BoilerBloc>()
        .state
        .history
        .where((p) => p.state != 'unavailable' && p.state != 'unknown')
        .toList()
        .reversed
        .toList();
    if (periods.isEmpty) {
      return Text(t.boiler.historyEmpty, style: AppTextStyles.bodySecondary);
    }
    final active = periods.where(
      (p) => !const {'off', 'closed', 'idle'}.contains(p.state),
    );
    final total = active.fold(Duration.zero, (sum, p) => sum + p.duration);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(
              Icons.insights_rounded,
              color: AppColors.primary,
            ),
            title: Text(
              t.boiler.historyOn(duration: _duration(total)),
              style: AppTextStyles.label,
            ),
          ),
          for (final p in periods.take(12)) ...[
            const Divider(indent: 16),
            ListTile(
              dense: true,
              title: Text(
                entity == null
                    ? p.state
                    : deviceStatusText(entity!.copyWith(state: p.state), kind),
                style: AppTextStyles.body,
              ),
              subtitle: Text(
                '${ClockTime.fromDateTime(p.start).hhmm} – ${ClockTime.fromDateTime(p.end).hhmm}',
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.start,
                style: AppTextStyles.labelSm,
              ),
              trailing: Text(
                _duration(p.duration),
                style: AppTextStyles.labelSm,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
