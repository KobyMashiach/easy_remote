import 'package:easy_remote/core/utils/i18n/strings.g.dart';
import 'package:easy_remote/features/energy/data/datasources/energy_prefs_local_data_source.dart';
import 'package:easy_remote/features/energy/data/datasources/energy_remote_data_source.dart';
import 'package:easy_remote/features/energy/data/repositories_impl/energy_repository_impl.dart';
import 'package:easy_remote/features/energy/domain/entities/energy_period.dart';
import 'package:easy_remote/features/energy/domain/entities/usage.dart';
import 'package:easy_remote/features/energy/presentation/bloc/energy_bloc.dart';
import 'package:easy_remote/features/energy/presentation/pages/energy_page.dart';
import 'package:easy_remote/features/energy/domain/repositories/energy_repository.dart';
import 'package:easy_remote/features/energy/presentation/widgets/energy_bars.dart';
import 'package:easy_remote/features/energy/presentation/widgets/energy_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// 10 kWh in the first bucket of any period, for the meter `s1`.
class _Remote implements EnergyRemoteDataSource {
  final bool partial;
  _Remote({this.partial = false});

  @override
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period) async =>
      DeviceUsage(
        sensorId: meter.sensorId,
        name: meter.name,
        buckets: [
          for (final (i, s) in period.bucketStarts.indexed)
            EnergyBucket(start: s, kwh: i == 0 ? 10 : 0),
        ],
        source: partial ? UsageSource.logs : UsageSource.statistics,
        partial: partial,
      );
}

Future<void> _pump(
  WidgetTester tester,
  List<EnergyMeter> meters, {
  bool partial = false,
  bool singleDevice = false,
  Set<String> excluded = const {},
}) async {
  LocaleSettings.setLocale(AppLocale.he);
  final now = DateTime(2026, 12, 9, 10);
  final bloc = EnergyBloc(
    repository: EnergyRepositoryImpl(
      remote: _Remote(partial: partial),
      prefs: MemoryEnergyPrefsLocalDataSource()..excluded.addAll(excluded),
      clock: () => now,
    ),
    clock: () => now,
  )..add(EnergyEvent.init(meters));
  await tester.binding.setSurfaceSize(const Size(430, 1600));
  await tester.pumpWidget(
    MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: BlocProvider.value(
          value: bloc,
          child: Scaffold(
            body: EnergyView(
              hasMeters: meters.isNotEmpty,
              singleDevice: singleDevice,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

const _boiler = EnergyMeter(sensorId: 's1', name: 'Boiler');

void main() {
  testWidgets('shows the cost of the month at the default price', (
    tester,
  ) async {
    await _pump(tester, const [_boiler]);
    expect(find.text('₪6.35'), findsWidgets);
    expect(find.text('10 ${t.energy.kwh}'), findsWidgets);
    expect(find.text('Boiler'), findsOneWidget);
    expect(find.text(t.energy.soFar), findsOneWidget);
    expect(
      tester.widget<EnergyBars>(find.byType(EnergyBars)).buckets,
      hasLength(31),
    );
  });

  testWidgets('switching to week shows 7 bars', (tester) async {
    await _pump(tester, const [_boiler]);
    await tester.tap(find.text(t.energy.periods.week));
    await tester.pumpAndSettle();
    expect(
      tester.widget<EnergyBars>(find.byType(EnergyBars)).buckets,
      hasLength(7),
    );
  });

  testWidgets('partial data says so', (tester) async {
    await _pump(tester, const [_boiler], partial: true);
    expect(find.text(t.energy.partial), findsOneWidget);
  });

  testWidgets('no metered devices: empty state', (tester) async {
    await _pump(tester, const []);
    expect(find.text(t.energy.empty), findsOneWidget);
  });

  testWidgets('a device left out of the home total still shows its own cost', (
    tester,
  ) async {
    await _pump(tester, const [_boiler], singleDevice: true, excluded: {'s1'});
    expect(find.text('₪6.35'), findsOneWidget);
  });

  testWidgets('in RTL the back arrow points back (right), next points left', (
    tester,
  ) async {
    await _pump(tester, const [_boiler]);
    Icon iconOf(String tooltip) => tester.widget<Icon>(
      find.descendant(
        of: find.byTooltip(tooltip),
        matching: find.byType(Icon),
      ),
    );
    // Both chevrons mirror in RTL, so "back" (→ on screen) is chevron_left.
    expect(iconOf(t.energy.previous).icon, Icons.chevron_left_rounded);
    expect(iconOf(t.energy.next).icon, Icons.chevron_right_rounded);
  });

  testWidgets('summary card shows a left-out device\'s own cost', (
    tester,
  ) async {
    LocaleSettings.setLocale(AppLocale.he);
    final repository = EnergyRepositoryImpl(
      remote: _Remote(),
      prefs: MemoryEnergyPrefsLocalDataSource()..excluded.add('s1'),
    );
    await tester.pumpWidget(
      RepositoryProvider<EnergyRepository>.value(
        value: repository,
        child: const MaterialApp(
          home: Scaffold(body: EnergySummaryCard(meter: _boiler)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('₪6.35'), findsNWidgets(2));
  });
}
