import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import '../../domain/repositories/energy_repository.dart';
import '../../domain/usecases/get_usage_report_usecase.dart';

part 'energy_bloc.freezed.dart';

@freezed
sealed class EnergyEvent with _$EnergyEvent {
  const factory EnergyEvent.init(
    List<EnergyMeter> meters, {
    @Default(EnergyPeriodKind.month) EnergyPeriodKind kind,
  }) = _Init;
  const factory EnergyEvent.setKind(EnergyPeriodKind kind) = _SetKind;
  const factory EnergyEvent.previous() = _Previous;
  const factory EnergyEvent.next() = _Next;
  const factory EnergyEvent.refresh() = _Refresh;
  const factory EnergyEvent.toggleIncluded(String sensorId) = _ToggleIncluded;
  const factory EnergyEvent.setPrice(double agorotPerKwh) = _SetPrice;
}

@freezed
sealed class EnergyState with _$EnergyState {
  const factory EnergyState.loading(
    EnergyPeriod period,
    UsageReport? report,
    double agorotPerKwh,
  ) = EnergyLoading;
  const factory EnergyState.loaded(
    EnergyPeriod period,
    UsageReport? report,
    double agorotPerKwh,
  ) = EnergyLoaded;
  const factory EnergyState.errorMessage(
    EnergyPeriod period,
    UsageReport? report,
    double agorotPerKwh,
    String error,
  ) = EnergyErrorMessage;
}

/// The usage screen: which period is shown, its report, and the price.
class EnergyBloc extends Bloc<EnergyEvent, EnergyState> {
  final EnergyRepository repository;
  final GetUsageReportUseCase getUsageReportUseCase;
  final DateTime Function() _clock;

  List<EnergyMeter> meters = const [];
  late EnergyPeriod period;
  UsageReport? report;

  EnergyBloc({required this.repository, DateTime Function()? clock})
    : getUsageReportUseCase = GetUsageReportUseCase(repository),
      _clock = clock ?? DateTime.now,
      super(
        EnergyState.loading(
          EnergyPeriod.containing(
            EnergyPeriodKind.month,
            (clock ?? DateTime.now)(),
          ),
          null,
          repository.agorotPerKwh,
        ),
      ) {
    period = state.period;
    on<_Init>((e, emit) {
      meters = e.meters;
      return _load(EnergyPeriod.containing(e.kind, _clock()), emit);
    });
    on<_SetKind>(
      (e, emit) => _load(EnergyPeriod.containing(e.kind, _clock()), emit),
    );
    on<_Previous>((_, emit) => _load(period.previous, emit));
    on<_Next>((_, emit) async {
      if (period.next.start.isAfter(_clock())) return;
      await _load(period.next, emit);
    });
    on<_Refresh>((_, emit) => _load(period, emit));
    on<_ToggleIncluded>(_toggleIncluded);
    on<_SetPrice>(_setPrice);
  }

  factory EnergyBloc.fromContext(BuildContext context) =>
      EnergyBloc(repository: context.read<EnergyRepository>());

  double get _price => repository.agorotPerKwh;

  Future<void> _load(EnergyPeriod next, Emitter<EnergyState> emit) async {
    period = next;
    // Keep the previous bars only while the same period refreshes.
    if (report?.period != next) report = null;
    emit(EnergyState.loading(period, report, _price));
    try {
      final fresh = await getUsageReportUseCase(meters, next);
      if (period != next) return; // The user moved on meanwhile.
      report = fresh;
      emit(EnergyState.loaded(period, report, _price));
    } catch (e) {
      debugPrint('EnergyBloc: $e');
      if (period != next) return;
      emit(EnergyState.errorMessage(period, report, _price, '$e'));
    }
  }

  Future<void> _toggleIncluded(
    _ToggleIncluded e,
    Emitter<EnergyState> emit,
  ) async {
    final included = repository.excluded.contains(e.sensorId);
    await repository.setIncluded(e.sensorId, included);
    report = report?.copyWith(excluded: repository.excluded);
    emit(EnergyState.loaded(period, report, _price));
  }

  Future<void> _setPrice(_SetPrice e, Emitter<EnergyState> emit) async {
    await repository.setAgorotPerKwh(e.agorotPerKwh);
    emit(
      state is EnergyLoading
          ? EnergyState.loading(period, report, _price)
          : EnergyState.loaded(period, report, _price),
    );
  }
}
