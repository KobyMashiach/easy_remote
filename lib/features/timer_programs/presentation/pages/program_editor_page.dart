import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/weekday_picker.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesStateX;
import '../../../devices/presentation/widgets/device_picker_sheet.dart';
import '../../domain/entities/timer_program.dart';
import '../bloc/programs_bloc.dart';

/// Makes or edits a program: its name, its days (Friday and Saturday to
/// start with) and, per device, when it turns on and off.
class ProgramEditorPage extends StatefulWidget {
  final TimerProgram? program;

  const ProgramEditorPage({super.key, this.program});

  @override
  State<ProgramEditorPage> createState() => _ProgramEditorPageState();
}

class _ProgramEditorPageState extends State<ProgramEditorPage> {
  late final _name = TextEditingController(
    text: widget.program?.name ?? t.programs.defaultName,
  );
  late Set<int> _days = {...?widget.program?.weekdays}.isEmpty
      ? {5, 6}
      : {...widget.program!.weekdays};
  late final List<ProgramEntry> _entries = [...?widget.program?.entries];
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<ClockTime?> _pickTime(ClockTime initial) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial.hour, minute: initial.minute),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    return picked == null ? null : ClockTime(picked.hour, picked.minute);
  }

  /// The program's devices, in the order they were added.
  List<String> get _deviceIds => <String>{
    for (final e in _entries) e.entityId,
  }.toList();

  /// Picks the program's devices: the ones in it come up ticked; a device
  /// unticked leaves with its hours, a new one comes with one window.
  Future<void> _pickDevices() async {
    final picked = await showDevicePicker(
      context,
      title: t.programs.addDevice,
      max: 20,
      initial: _deviceIds,
      filter: (e) => e.domain == 'climate' || e.isToggleable,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _entries.removeWhere((e) => !picked.contains(e.entityId));
      final have = _deviceIds.toSet();
      for (final id in picked.where((id) => !have.contains(id))) {
        _addWindow(id);
      }
    });
  }

  /// Another on/off window for a device already in the program.
  void _addWindow(String entityId) {
    final last = _entries.where((e) => e.entityId == entityId).lastOrNull;
    // After the last window: an hour later, for as long.
    final start = last == null
        ? const ClockTime(16, 0)
        : ClockTime((last.end.hour + 1) % 24, last.end.minute);
    final end = ClockTime((start.hour + 3) % 24, start.minute);
    // Kept next to the device's other windows.
    final at = _entries.lastIndexWhere((e) => e.entityId == entityId);
    final entry = ProgramEntry(entityId: entityId, start: start, end: end);
    if (at < 0) {
      _entries.add(entry);
    } else {
      _entries.insert(at + 1, entry);
    }
  }

  Future<void> _editTime(int i, {required bool start}) async {
    final e = _entries[i];
    final picked = await _pickTime(start ? e.start : e.end);
    if (picked == null) return;
    setState(() {
      _entries[i] = ProgramEntry(
        entityId: e.entityId,
        start: start ? picked : e.start,
        end: start ? e.end : picked,
      );
    });
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty || _days.isEmpty || _entries.isEmpty) {
      showAppSnack(context, t.programs.incomplete);
      return;
    }
    final devices = context.read<DevicesBloc>().state;
    final base = widget.program;
    final program = TimerProgram(
      id: base?.id ?? TimerProgram.newId(DateTime.now()),
      name: name,
      weekdays: _days,
      entries: _entries,
      enabled: base?.enabled ?? true,
      timerIds: base?.timerIds ?? const [],
    );
    setState(() => _saving = true);
    context.read<ProgramsBloc>().add(
      ProgramsEvent.save(
        program,
        deviceNames: {
          for (final e in _entries)
            e.entityId: devices.entity(e.entityId)?.friendlyName ?? e.entityId,
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DevicesBloc>().state;
    return BlocListener<ProgramsBloc, ProgramsState>(
      listener: (context, state) {
        if (!_saving) return;
        switch (state) {
          case Saved():
            Navigator.of(context).pop();
            showAppSnack(context, t.programs.saved);
          case ErrorMessage(:final error):
            setState(() => _saving = false);
            showAppSnack(context, t.common.error(message: error));
          default:
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.program == null ? t.programs.create : t.programs.edit,
          ),
          actions: [
            if (widget.program != null)
              IconButton(
                tooltip: t.common.delete,
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () {
                  context.read<ProgramsBloc>().add(
                    ProgramsEvent.delete(widget.program!),
                  );
                  Navigator.of(context).pop();
                },
              ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            child: FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(t.programs.save),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            0,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
          children: [
            Text(t.programs.hint, style: AppTextStyles.bodySecondary),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: t.programs.name),
            ),
            SectionLabel(t.programs.days),
            WeekdayPicker(
              selected: _days,
              onChanged: (d) => setState(() => _days = d),
            ),
            SectionLabel(t.programs.devices),
            if (_entries.isEmpty)
              EmptyState(
                icon: Icons.ac_unit_rounded,
                title: t.programs.noDevices,
              ),
            for (final id in _deviceIds)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              devices.entity(id)?.friendlyName ?? id,
                              style: AppTextStyles.label,
                            ),
                          ),
                          IconButton(
                            tooltip: t.programs.removeDevice,
                            icon: const Icon(Icons.delete_outline_rounded),
                            onPressed: () => setState(
                              () => _entries.removeWhere(
                                (e) => e.entityId == id,
                              ),
                            ),
                          ),
                        ],
                      ),
                      for (final (i, e) in _entries.indexed)
                        if (e.entityId == id)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _TimeButton(
                                    label: t.programs.on,
                                    time: e.start,
                                    onTap: () => _editTime(i, start: true),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: _TimeButton(
                                    label: e.end.compareTo(e.start) <= 0
                                        ? '${t.programs.off} · ${t.programs.overnight}'
                                        : t.programs.off,
                                    time: e.end,
                                    onTap: () => _editTime(i, start: false),
                                  ),
                                ),
                                // The last window goes with the device.
                                if (_entries
                                        .where((x) => x.entityId == id)
                                        .length >
                                    1)
                                  IconButton(
                                    tooltip: t.common.delete,
                                    icon: const Icon(Icons.close_rounded),
                                    onPressed: () =>
                                        setState(() => _entries.removeAt(i)),
                                  ),
                              ],
                            ),
                          ),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          onPressed: () => setState(() => _addWindow(id)),
                          icon: const Icon(Icons.add_rounded),
                          label: Text(t.programs.addWindow),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: _pickDevices,
              icon: const Icon(Icons.devices_other_rounded),
              label: Text(
                _entries.isEmpty
                    ? t.programs.addDevice
                    : t.programs.pickDevices,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeButton extends StatelessWidget {
  final String label;
  final ClockTime time;
  final VoidCallback onTap;

  const _TimeButton({
    required this.label,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceMuted,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutter,
            vertical: AppSpacing.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.labelSm),
              Text(
                time.hhmm,
                textDirection: TextDirection.ltr,
                style: AppTextStyles.headline.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
