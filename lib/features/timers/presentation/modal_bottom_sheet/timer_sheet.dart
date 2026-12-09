import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/weekday_picker.dart';
import '../../domain/entities/timer_rule.dart';
import '../bloc/timers_bloc.dart';

/// The unified timer for any device: turn on at, turn off at (a time or a
/// countdown), or an on-and-off window — all saved as Home Assistant
/// automations, so they run with the phone off.
Future<void> showTimerSheet(
  BuildContext context, {
  required String entityId,
  required String deviceName,
}) {
  return showAppSheet<void>(
    context,
    title: t.timers.title,
    expand: true,
    builder: (_) => BlocProvider(
      create: (context) =>
          TimersBloc.fromContext(context, entityId)
            ..add(const TimersEvent.init()),
      child: _TimerSheet(entityId: entityId, deviceName: deviceName),
    ),
  );
}

enum _OffKind { clock, countdown }

enum _WindowEnd { time, duration }

class _TimerSheet extends StatefulWidget {
  final String entityId;
  final String deviceName;

  const _TimerSheet({required this.entityId, required this.deviceName});

  @override
  State<_TimerSheet> createState() => _TimerSheetState();
}

class _TimerSheetState extends State<_TimerSheet> {
  static const _durations = [15, 30, 60, 90, 120, 180];

  TimerMode _mode = TimerMode.turnOnAt;
  _OffKind _offKind = _OffKind.clock;
  _WindowEnd _windowEnd = _WindowEnd.time;
  bool _repeat = false;
  Set<int> _days = {};
  ClockTime _start = const ClockTime(7, 0);
  ClockTime _end = const ClockTime(8, 0);
  int _minutes = 60;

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

  TimerRule _buildRule() {
    final now = DateTime.now();
    final id = TimerRule.newId(now);
    if (_mode == TimerMode.turnOffAt && _offKind == _OffKind.countdown) {
      return TimerRule.countdown(
        id: id,
        entityId: widget.entityId,
        duration: Duration(minutes: _minutes),
        now: now,
      );
    }
    final start = _mode == TimerMode.turnOffAt ? null : _start;
    final end = switch (_mode) {
      TimerMode.turnOnAt => null,
      TimerMode.turnOffAt => _end,
      TimerMode.window =>
        _windowEnd == _WindowEnd.duration
            ? _start.add(Duration(minutes: _minutes))
            : _end,
    };
    if (_repeat && _days.isNotEmpty) {
      return TimerRule(
        id: id,
        entityId: widget.entityId,
        mode: _mode,
        start: start,
        end: end,
        weekdays: _days,
      );
    }
    return TimerRule.once(
      id: id,
      entityId: widget.entityId,
      mode: _mode,
      start: start,
      end: end,
      now: now,
    );
  }

  String _durationLabel(int minutes) => minutes < 60
      ? t.common.minutesShort(n: minutes)
      : '${minutes ~/ 60}:${(minutes % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final countdown =
        _mode == TimerMode.turnOffAt && _offKind == _OffKind.countdown;
    return BlocConsumer<TimersBloc, TimersState>(
      listener: (context, state) {
        switch (state) {
          case Saved():
            showAppSnack(context, t.timers.created);
          case ErrorMessage(:final error):
            showAppSnack(
              context,
              error.contains('ir-timer')
                  ? t.backend.irTimerIos
                  : t.common.error(message: error),
            );
          default:
        }
      },
      builder: (context, state) {
        final busy = state is Loading;
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            0,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
          children: [
            ChoicePills<TimerMode>(
              values: TimerMode.values,
              selected: {_mode},
              icon: (m) => switch (m) {
                TimerMode.turnOnAt => Icons.power_rounded,
                TimerMode.turnOffAt => Icons.power_off_rounded,
                TimerMode.window => Icons.date_range_rounded,
              },
              label: (m) => switch (m) {
                TimerMode.turnOnAt => t.timers.modeOn,
                TimerMode.turnOffAt => t.timers.modeOff,
                TimerMode.window => t.timers.modeWindow,
              },
              onTap: (m) => setState(() => _mode = m),
            ),
            const SizedBox(height: AppSpacing.gutter),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_mode == TimerMode.turnOffAt) ...[
                    ChoicePills<_OffKind>(
                      values: _OffKind.values,
                      selected: {_offKind},
                      label: (k) => k == _OffKind.clock
                          ? t.timers.clock
                          : t.timers.countdown,
                      onTap: (k) => setState(() => _offKind = k),
                    ),
                    const SizedBox(height: AppSpacing.gutter),
                  ],
                  if (_mode != TimerMode.turnOffAt)
                    _TimeRow(
                      label: _mode == TimerMode.window
                          ? t.timers.startAt
                          : t.timers.at,
                      time: _start,
                      onTap: () async {
                        final time = await _pickTime(_start);
                        if (time != null) setState(() => _start = time);
                      },
                    ),
                  if (_mode == TimerMode.turnOffAt && !countdown)
                    _TimeRow(
                      label: t.timers.endAt,
                      time: _end,
                      onTap: () async {
                        final time = await _pickTime(_end);
                        if (time != null) setState(() => _end = time);
                      },
                    ),
                  if (_mode == TimerMode.window) ...[
                    const SizedBox(height: AppSpacing.sm),
                    ChoicePills<_WindowEnd>(
                      values: _WindowEnd.values,
                      selected: {_windowEnd},
                      label: (e) => e == _WindowEnd.time
                          ? t.timers.useEndTime
                          : t.timers.useDuration,
                      onTap: (e) => setState(() => _windowEnd = e),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (_windowEnd == _WindowEnd.time)
                      _TimeRow(
                        label: t.timers.endAt,
                        time: _end,
                        onTap: () async {
                          final time = await _pickTime(_end);
                          if (time != null) setState(() => _end = time);
                        },
                      ),
                  ],
                  if (countdown ||
                      (_mode == TimerMode.window &&
                          _windowEnd == _WindowEnd.duration)) ...[
                    Text(t.timers.duration, style: AppTextStyles.labelSm),
                    const SizedBox(height: AppSpacing.base),
                    ChoicePills<int>(
                      values: _durations,
                      selected: {_minutes},
                      label: _durationLabel,
                      onTap: (m) => setState(() => _minutes = m),
                    ),
                  ],
                  if (!countdown) ...[
                    const Divider(height: AppSpacing.lg),
                    ChoicePills<bool>(
                      values: const [false, true],
                      selected: {_repeat},
                      label: (r) => r ? t.timers.repeat : t.timers.once,
                      onTap: (r) => setState(() {
                        _repeat = r;
                        if (r && _days.isEmpty) _days = {1, 2, 3, 4, 5, 6, 7};
                      }),
                    ),
                    if (_repeat) ...[
                      const SizedBox(height: AppSpacing.gutter),
                      WeekdayPicker(
                        selected: _days,
                        onChanged: (d) => setState(() => _days = d),
                      ),
                    ],
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutter),
            FilledButton.icon(
              onPressed: busy || (_repeat && !countdown && _days.isEmpty)
                  ? null
                  : () => context.read<TimersBloc>().add(
                      TimersEvent.save(
                        _buildRule(),
                        deviceName: widget.deviceName,
                      ),
                    ),
              icon: busy
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.check_rounded),
              label: Text(t.timers.create),
            ),
            SectionLabel(t.timers.existing),
            if (state.timers.isEmpty)
              Text(t.timers.none, style: AppTextStyles.bodySecondary)
            else
              for (final rule in state.timers)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: TimerRuleTile(rule: rule),
                ),
          ],
        );
      },
    );
  }
}

class _TimeRow extends StatelessWidget {
  final String label;
  final ClockTime time;
  final VoidCallback onTap;

  const _TimeRow({
    required this.label,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.base),
        child: Row(
          children: [
            Text(label, style: AppTextStyles.label),
            const Spacer(),
            Text(
              time.hhmm,
              textDirection: TextDirection.ltr,
              style: AppTextStyles.headline.copyWith(color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

/// One timer: what it does and when, with its switch and delete button;
/// [title] names the device where timers of several devices are listed.
class TimerRuleTile extends StatelessWidget {
  final TimerRule rule;
  final String? title;

  const TimerRuleTile({super.key, required this.rule, this.title});

  String get _summary => switch (rule.mode) {
    TimerMode.turnOnAt => t.timers.summaryOn(time: rule.start!.hhmm),
    TimerMode.turnOffAt => t.timers.summaryOff(time: rule.end!.hhmm),
    TimerMode.window => t.timers.summaryWindow(
      start: rule.start!.hhmm,
      end: rule.end!.hhmm,
    ),
  };

  String get _when {
    if (!rule.isRecurring) {
      final date = rule.onceDate;
      return t.timers.onceOn(
        date: date == null ? '' : '${date.day}/${date.month}',
      );
    }
    if (rule.weekdays.length == 7) return t.timers.everyDay;
    return [
      for (final d in const [7, 1, 2, 3, 4, 5, 6])
        if (rule.weekdays.contains(d)) WeekdayPicker.label(d),
    ].join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<TimersBloc>();
    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.gutter,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Icon(
            switch (rule.mode) {
              TimerMode.turnOnAt => Icons.power_rounded,
              TimerMode.turnOffAt => Icons.power_off_rounded,
              TimerMode.window => Icons.date_range_rounded,
            },
            color: rule.enabled ? AppColors.primary : AppColors.inkTertiary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.inkSecondary,
                    ),
                  ),
                Text(
                  _summary,
                  style: AppTextStyles.label,
                  textDirection: TextDirection.rtl,
                ),
                Text(_when, style: AppTextStyles.labelSm),
              ],
            ),
          ),
          Switch(
            value: rule.enabled,
            onChanged: (v) => bloc.add(TimersEvent.setEnabled(rule, v)),
          ),
          IconButton(
            tooltip: t.common.delete,
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () => bloc.add(TimersEvent.delete(rule)),
          ),
        ],
      ),
    );
  }
}
