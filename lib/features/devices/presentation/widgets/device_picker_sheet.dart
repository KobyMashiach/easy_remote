import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/devices_bloc.dart';
import 'device_status_text.dart';

/// Picks one or several devices. Single mode returns as soon as a row is
/// tapped; multi mode returns the ordered selection on "Done".
Future<List<String>?> showDevicePicker(
  BuildContext context, {
  required String title,
  bool Function(HaEntity)? filter,
  int max = 1,
  List<String> initial = const [],
}) {
  return showAppSheet<List<String>>(
    context,
    title: title,
    expand: true,
    builder: (_) => _DevicePicker(filter: filter, max: max, initial: initial),
  );
}

class _DevicePicker extends StatefulWidget {
  final bool Function(HaEntity)? filter;
  final int max;
  final List<String> initial;

  const _DevicePicker({
    required this.filter,
    required this.max,
    required this.initial,
  });

  @override
  State<_DevicePicker> createState() => _DevicePickerState();
}

class _DevicePickerState extends State<_DevicePicker> {
  late final List<String> _selected = [...widget.initial];
  String _query = '';

  bool get _multi => widget.max > 1;

  void _tap(String entityId) {
    if (!_multi) {
      Navigator.pop(context, [entityId]);
      return;
    }
    setState(() {
      if (!_selected.remove(entityId) && _selected.length < widget.max) {
        _selected.add(entityId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DevicesBloc>().state;
    final query = _query.toLowerCase();
    final devices = state.devices
        .where((e) => widget.filter?.call(e) ?? true)
        .where(
          (e) =>
              query.isEmpty ||
              e.friendlyName.toLowerCase().contains(query) ||
              e.entityId.contains(query),
        )
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.marginMobile,
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: t.common.search,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        if (_multi)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.marginMobile,
              AppSpacing.sm,
              AppSpacing.marginMobile,
              0,
            ),
            child: Row(
              children: [
                Text(
                  t.widgets.selected(n: _selected.length, max: widget.max),
                  style: AppTextStyles.bodySecondary,
                ),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(96, 40),
                  ),
                  onPressed: () => Navigator.pop(context, _selected),
                  child: Text(t.common.done),
                ),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            itemCount: devices.length,
            itemBuilder: (context, i) {
              final entity = devices[i];
              final kind = state.kindOf(entity.entityId);
              final index = _selected.indexOf(entity.entityId);
              final accent = DeviceVisuals.accent(kind, state: entity.state);
              return ListTile(
                onTap: () => _tap(entity.entityId),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                leading: CircleAvatar(
                  backgroundColor: accent.withValues(alpha: 0.12),
                  child: Icon(
                    DeviceVisuals.icon(kind, active: entity.isActive),
                    color: accent,
                  ),
                ),
                title: Text(entity.friendlyName, style: AppTextStyles.label),
                subtitle: Text(
                  deviceStatusText(entity, kind),
                  style: AppTextStyles.labelSm,
                ),
                trailing: _multi
                    ? AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        child: index >= 0
                            ? CircleAvatar(
                                key: ValueKey(index),
                                radius: 13,
                                backgroundColor: AppColors.primary,
                                child: Text(
                                  '${index + 1}',
                                  style: AppTextStyles.labelSm.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.circle_outlined,
                                color: AppColors.outline,
                              ),
                      )
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
