import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesStateX;
import '../../domain/entities/timer_rule.dart';
import '../bloc/timers_bloc.dart';
import '../modal_bottom_sheet/timer_sheet.dart';

/// Every timer in the home in one place: countdowns running right now (a
/// boiler set for an hour, here or in Smart Life) and the scheduled timers
/// of every device, soonest first.
class TimersPage extends StatelessWidget {
  const TimersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TimersBloc.fromContext(context, null)..add(const TimersEvent.init()),
      child: const _TimersView(),
    );
  }
}

class _TimersView extends StatefulWidget {
  const _TimersView();

  @override
  State<_TimersView> createState() => _TimersViewState();
}

class _TimersViewState extends State<_TimersView> {
  late final Timer _tick;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _tick.cancel();
    super.dispose();
  }

  /// The next moment a timer fires; far ahead when unknown or off.
  DateTime _next(TimerRule r) {
    final far = DateTime(9999);
    if (!r.enabled) return far;
    DateTime? best;
    for (var d = 0; d < 8; d++) {
      final day = DateTime(_now.year, _now.month, _now.day + d);
      if (r.isRecurring
          ? !r.weekdays.contains(day.weekday)
          : r.onceDate == null) {
        continue;
      }
      if (!r.isRecurring && d > 0) break;
      final base = r.isRecurring ? day : r.onceDate!;
      for (final t in [if (r.hasOn) r.start, if (r.hasOff) r.end]) {
        if (t == null) continue;
        final at = DateTime(base.year, base.month, base.day, t.hour, t.minute);
        if (at.isAfter(_now) && (best == null || at.isBefore(best))) best = at;
      }
    }
    return best ?? far;
  }

  String _left(Duration d) {
    final h = d.inHours, m = d.inMinutes % 60, s = d.inSeconds % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }

  void _open(String entityId) =>
      context.pushNamed(Routing.device, queryParameters: {'entity': entityId});

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DevicesBloc>().state;
    final running = <(HaEntity, AutoOffState)>[
      for (final e in devices.entities.values)
        if (e.isActive)
          if (AutoOffState.fromAttributes(e.attributes) case final s?
              when s.endsAt.isAfter(_now))
            (e, s),
    ]..sort((a, b) => a.$2.endsAt.compareTo(b.$2.endsAt));

    return Scaffold(
      appBar: AppBar(title: Text(t.timers.pageTitle)),
      body: BlocBuilder<TimersBloc, TimersState>(
        builder: (context, state) {
          final timers = [...state.timers]
            ..sort((a, b) => _next(a).compareTo(_next(b)));
          final loading = state is Loading && timers.isEmpty;
          return RefreshIndicator(
            onRefresh: () async =>
                context.read<TimersBloc>().add(const TimersEvent.init()),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                0,
                AppSpacing.marginMobile,
                120,
              ),
              children: [
                Text(t.timers.pageSubtitle, style: AppTextStyles.bodySecondary),
                if (running.isNotEmpty) ...[
                  SectionLabel(t.timers.running),
                  for (final (entity, timer) in running)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: AppCard(
                        onTap: () => _open(entity.entityId),
                        child: Row(
                          children: [
                            SizedBox.square(
                              dimension: 40,
                              child: CircularProgressIndicator(
                                value: timer.fraction(_now),
                                strokeWidth: 4,
                                color: AppColors.primary,
                                backgroundColor: AppColors.surfaceMuted,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutter),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entity.friendlyName,
                                    style: AppTextStyles.label,
                                  ),
                                  Text(
                                    t.timers.endsIn(
                                      time: _left(timer.remaining(_now)),
                                    ),
                                    style: AppTextStyles.labelSm,
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_left_rounded,
                              color: AppColors.inkTertiary,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
                if (timers.isNotEmpty) ...[
                  SectionLabel(t.timers.scheduled),
                  for (final rule in timers)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: GestureDetector(
                        onTap: () =>
                            showTimerSheet(
                              context,
                              entityId: rule.entityId,
                              deviceName:
                                  devices.entity(rule.entityId)?.friendlyName ??
                                  rule.entityId,
                            ).then((_) {
                              if (context.mounted) {
                                context.read<TimersBloc>().add(
                                  const TimersEvent.init(),
                                );
                              }
                            }),
                        child: TimerRuleTile(
                          rule: rule,
                          title:
                              devices.entity(rule.entityId)?.friendlyName ??
                              rule.entityId,
                        ),
                      ),
                    ),
                ],
                if (loading)
                  const Padding(
                    padding: EdgeInsets.all(AppSpacing.xl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (running.isEmpty && timers.isEmpty)
                  EmptyState(
                    icon: Icons.timer_off_rounded,
                    title: t.timers.emptyAll,
                    subtitle: t.timers.emptyAllHint,
                  ),
                if (state case ErrorMessage(:final error))
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: Text(
                      t.common.error(message: error),
                      style: AppTextStyles.labelSm.copyWith(
                        color: AppColors.danger,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
