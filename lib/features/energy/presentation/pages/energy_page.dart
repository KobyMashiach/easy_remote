import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc;
import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import '../../domain/usecases/find_meters_usecase.dart';
import '../bloc/energy_bloc.dart';
import '../energy_format.dart';
import '../widgets/energy_bars.dart';
import '../widgets/price_sheet.dart';

/// Consumption and cost: the whole home, or one device when [sensorId] is
/// given.
class EnergyPage extends StatelessWidget {
  final String? sensorId;
  final EnergyPeriodKind kind;

  const EnergyPage({
    super.key,
    this.sensorId,
    this.kind = EnergyPeriodKind.month,
  });

  @override
  Widget build(BuildContext context) {
    final devices = context.read<DevicesBloc>().state;
    final all = findMeters(devices.entities, devices.settings);
    final meters = sensorId == null
        ? all
        : all.where((m) => m.sensorId == sensorId).toList();
    final title = sensorId == null || meters.isEmpty
        ? t.energy.title
        : meters.first.name;
    return BlocProvider(
      create: (context) =>
          EnergyBloc.fromContext(context)
            ..add(EnergyEvent.init(meters, kind: kind)),
      child: Scaffold(
        appBar: AppBar(title: Text(title, style: AppTextStyles.title)),
        body: EnergyView(
          hasMeters: meters.isNotEmpty,
          singleDevice: sensorId != null,
        ),
      ),
    );
  }
}

class EnergyView extends StatelessWidget {
  final bool hasMeters;
  final bool singleDevice;

  const EnergyView({
    super.key,
    required this.hasMeters,
    this.singleDevice = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!hasMeters) {
      return Center(
        child: EmptyState(
          icon: Icons.electric_meter_rounded,
          title: t.energy.empty,
          subtitle: t.energy.emptyHint,
        ),
      );
    }
    return BlocConsumer<EnergyBloc, EnergyState>(
      listener: (context, state) {
        if (state case EnergyErrorMessage(:final error)) {
          showAppSnack(context, t.common.error(message: error));
        }
      },
      builder: (context, state) {
        final bloc = context.read<EnergyBloc>();
        final report = state.report;
        final price = state.agorotPerKwh;
        final loading = state is EnergyLoading;
        final now = DateTime.now();
        final current = state.period.isCurrent(now);
        // One device's screen shows that device, even when it is left out
        // of the home total.
        final device = singleDevice && (report?.devices.isNotEmpty ?? false)
            ? report!.devices.first
            : null;
        final total = device?.totalKwh ?? report?.totalKwh ?? 0;
        final buckets = device?.buckets ?? report?.buckets;
        final partial = device?.partial ?? report?.partial ?? false;
        final noSource =
            report?.devices.any((d) => d.source == UsageSource.none) ?? false;

        return RefreshIndicator(
          onRefresh: () async => bloc.add(const EnergyEvent.refresh()),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.marginMobile,
              AppSpacing.base,
              AppSpacing.marginMobile,
              AppSpacing.xl,
            ),
            children: [
              Center(
                child: ChoicePills<EnergyPeriodKind>(
                  values: EnergyPeriodKind.values,
                  selected: {state.period.kind},
                  label: periodKindLabel,
                  color: (_) => AppColors.heat,
                  onTap: (k) => bloc.add(EnergyEvent.setKind(k)),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  // Chevrons mirror in RTL: chevron_left shows as "›", on
                  // the right, pointing back in time.
                  IconButton(
                    tooltip: t.energy.previous,
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: () => bloc.add(const EnergyEvent.previous()),
                  ),
                  Expanded(
                    child: Text(
                      periodLabel(state.period),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label,
                    ),
                  ),
                  IconButton(
                    tooltip: t.energy.next,
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: current
                        ? null
                        : () => bloc.add(const EnergyEvent.next()),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            singleDevice
                                ? t.energy.title
                                : t.energy.homeTotal,
                            style: AppTextStyles.labelSm,
                          ),
                        ),
                        if (current) _Chip(t.energy.soFar),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AnimatedOpacity(
                      opacity: loading && report == null ? 0.3 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            formatShekels(costShekels(total, price)),
                            textDirection: TextDirection.ltr,
                            style: AppTextStyles.display,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            '${formatKwh(total)} ${t.energy.kwh}',
                            style: AppTextStyles.bodySecondary,
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        final value = await showPriceSheet(context, price);
                        if (value != null) {
                          bloc.add(EnergyEvent.setPrice(value));
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xs,
                        ),
                        child: Text(
                          '${t.energy.price}: ${t.energy.priceValue(value: formatKwh(price))}',
                          style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (loading && report == null)
                      const SizedBox(
                        height: 160,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else
                      EnergyBars(
                        buckets:
                            buckets ??
                            [
                              for (final s in state.period.bucketStarts)
                                EnergyBucket(start: s, kwh: 0),
                            ],
                        resolution: state.period.resolution,
                      ),
                  ],
                ),
              ),
              if (partial) ...[
                const SizedBox(height: AppSpacing.sm),
                _Note(
                  icon: Icons.info_outline_rounded,
                  text: noSource ? t.energy.enableStats : t.energy.partial,
                ),
              ],
              if (!singleDevice && report != null) ...[
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final (i, d) in report.devices.indexed) ...[
                        if (i > 0) const Divider(indent: AppSpacing.gutter),
                        _DeviceRow(
                          usage: d,
                          price: price,
                          homeTotal: total,
                          included: !report.excluded.contains(d.sensorId),
                          onToggle: () => bloc.add(
                            EnergyEvent.toggleIncluded(d.sensorId),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _DeviceRow extends StatelessWidget {
  final DeviceUsage usage;
  final double price;
  final double homeTotal;
  final bool included;
  final VoidCallback onToggle;

  const _DeviceRow({
    required this.usage,
    required this.price,
    required this.homeTotal,
    required this.included,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final kwh = usage.totalKwh;
    final String detail;
    if (usage.source == UsageSource.none) {
      detail = t.energy.noData;
    } else if (!included) {
      detail = '${formatKwh(kwh)} ${t.energy.kwh} · ${t.energy.excluded}';
    } else {
      final share = homeTotal == 0 ? 0 : (kwh / homeTotal * 100).round();
      detail =
          '${formatKwh(kwh)} ${t.energy.kwh} · ${t.energy.share(percent: share)}';
    }
    return ListTile(
      title: Text(usage.name, style: AppTextStyles.label),
      subtitle: Text(detail, style: AppTextStyles.labelSm),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            formatShekels(costShekels(kwh, price)),
            textDirection: TextDirection.ltr,
            style: AppTextStyles.label.copyWith(
              color: included ? AppColors.ink : AppColors.inkTertiary,
            ),
          ),
          Tooltip(
            message: t.energy.includeInTotal,
            child: Switch(value: included, onChanged: (_) => onToggle()),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip(this.text);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.sm,
      vertical: AppSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: AppColors.heat.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AppRadius.full),
    ),
    child: Text(
      text,
      style: AppTextStyles.labelSm.copyWith(
        color: AppColors.heat,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _Note extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Note({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) => AppCard(
    color: AppColors.surfaceMuted,
    padding: const EdgeInsets.all(AppSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.inkSecondary),
        const SizedBox(width: AppSpacing.base),
        Expanded(child: Text(text, style: AppTextStyles.bodySecondary)),
      ],
    ),
  );
}
