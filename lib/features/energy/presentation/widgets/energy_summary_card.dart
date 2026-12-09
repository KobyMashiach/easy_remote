import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import '../../domain/repositories/energy_repository.dart';
import '../energy_format.dart';

/// What one device cost today and this month; opens its usage screen.
class EnergySummaryCard extends StatefulWidget {
  final EnergyMeter meter;

  const EnergySummaryCard({super.key, required this.meter});

  @override
  State<EnergySummaryCard> createState() => _EnergySummaryCardState();
}

class _EnergySummaryCardState extends State<EnergySummaryCard> {
  late Future<(double, double)?> _kwh = _load();

  @override
  void didUpdateWidget(EnergySummaryCard old) {
    super.didUpdateWidget(old);
    if (old.meter != widget.meter) _kwh = _load();
  }

  Future<(double, double)?> _load() async {
    final repository = context.read<EnergyRepository>();
    final now = DateTime.now();
    try {
      final reports = await Future.wait([
        repository.report([
          widget.meter,
        ], EnergyPeriod.containing(EnergyPeriodKind.day, now)),
        repository.report([
          widget.meter,
        ], EnergyPeriod.containing(EnergyPeriodKind.month, now)),
      ]);
      // The device's own figures, whether or not it counts in the home
      // total.
      double kwh(UsageReport r) =>
          r.devices.isEmpty ? 0 : r.devices.first.totalKwh;
      return (kwh(reports[0]), kwh(reports[1]));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final price = context.read<EnergyRepository>().agorotPerKwh;
    return AppCard(
      onTap: () => context.pushNamed(
        Routing.energy,
        queryParameters: {'sensor': widget.meter.sensorId},
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: FutureBuilder<(double, double)?>(
        future: _kwh,
        builder: (context, snapshot) {
          String cost(double? kwh) =>
              kwh == null ? '—' : formatShekels(costShekels(kwh, price));
          final value = snapshot.data;
          return Row(
            children: [
              const Icon(
                Icons.insights_rounded,
                color: AppColors.heat,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Text(t.energy.title, style: AppTextStyles.labelSm),
              ),
              _Figure(label: t.energy.today, value: cost(value?.$1)),
              const SizedBox(width: AppSpacing.gutter),
              _Figure(label: t.energy.thisMonth, value: cost(value?.$2)),
              const Icon(
                Icons.chevron_left_rounded,
                color: AppColors.inkTertiary,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  final String label;
  final String value;
  const _Figure({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(
        value,
        textDirection: TextDirection.ltr,
        style: AppTextStyles.label,
      ),
      Text(
        label,
        style: AppTextStyles.labelSm.copyWith(color: AppColors.inkTertiary),
      ),
    ],
  );
}
