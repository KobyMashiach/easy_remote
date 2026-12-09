import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../domain/entities/state_period.dart';
import '../../domain/repositories/devices_repository.dart';
import '../../domain/usecases/cancel_boiler_timer_usecase.dart';
import '../../domain/usecases/get_boiler_timer_usecase.dart';
import '../../domain/usecases/get_entity_history_usecase.dart';
import '../../domain/usecases/start_boiler_timer_usecase.dart';

part 'boiler_bloc.freezed.dart';

@freezed
sealed class BoilerEvent with _$BoilerEvent {
  const factory BoilerEvent.init() = _Init;
  const factory BoilerEvent.startPreset(int minutes) = _StartPreset;
  const factory BoilerEvent.stop() = _Stop;
  const factory BoilerEvent.loadHistory() = _LoadHistory;

  /// The device went off on its own (the auto-off fired, or a wall switch):
  /// forget the countdown without touching the server.
  const factory BoilerEvent.turnedOff() = _TurnedOff;
}

@freezed
sealed class BoilerState with _$BoilerState {
  const factory BoilerState.initial(
    AutoOffState? timer,
    List<StatePeriod> history,
  ) = Initial;
  const factory BoilerState.loading(
    AutoOffState? timer,
    List<StatePeriod> history,
  ) = Loading;
  const factory BoilerState.loaded(
    AutoOffState? timer,
    List<StatePeriod> history,
  ) = Loaded;
  const factory BoilerState.errorMessage(
    AutoOffState? timer,
    List<StatePeriod> history,
    String error,
  ) = ErrorMessage;
}

class BoilerBloc extends Bloc<BoilerEvent, BoilerState> {
  final String entityId;
  AutoOffState? timer;
  List<StatePeriod> history = const [];

  final GetBoilerTimerUseCase getBoilerTimerUseCase;
  final StartBoilerTimerUseCase startBoilerTimerUseCase;
  final CancelBoilerTimerUseCase cancelBoilerTimerUseCase;
  final GetEntityHistoryUseCase getEntityHistoryUseCase;

  BoilerBloc({
    required this.entityId,
    required this.getBoilerTimerUseCase,
    required this.startBoilerTimerUseCase,
    required this.cancelBoilerTimerUseCase,
    required this.getEntityHistoryUseCase,
  }) : super(const BoilerState.initial(null, [])) {
    on<_Init>(_init);
    on<_StartPreset>(_startPreset);
    on<_Stop>(_stop);
    on<_LoadHistory>(_loadHistory);
    on<_TurnedOff>(_turnedOff);
  }

  factory BoilerBloc.fromContext(BuildContext context, String entityId) {
    final repository = context.read<DevicesRepository>();
    return BoilerBloc(
      entityId: entityId,
      getBoilerTimerUseCase: GetBoilerTimerUseCase(repository),
      startBoilerTimerUseCase: StartBoilerTimerUseCase(repository),
      cancelBoilerTimerUseCase: CancelBoilerTimerUseCase(repository),
      getEntityHistoryUseCase: GetEntityHistoryUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<BoilerState> emit) async {
    emit(.loading(timer, history));
    try {
      timer = await getBoilerTimerUseCase(entityId);
      emit(.loaded(timer, history));
    } catch (e) {
      debugPrint('BoilerBloc init: $e');
      emit(.errorMessage(timer, history, '$e'));
    }
  }

  FutureOr<void> _startPreset(
    _StartPreset event,
    Emitter<BoilerState> emit,
  ) async {
    emit(.loading(timer, history));
    try {
      timer = await startBoilerTimerUseCase(
        entityId,
        Duration(minutes: event.minutes),
      );
      emit(.loaded(timer, history));
    } catch (e) {
      debugPrint('BoilerBloc preset: $e');
      emit(.errorMessage(timer, history, '$e'));
    }
  }

  FutureOr<void> _stop(_Stop event, Emitter<BoilerState> emit) async {
    final previous = timer;
    timer = null;
    emit(.loading(timer, history));
    try {
      await cancelBoilerTimerUseCase(entityId);
      emit(.loaded(timer, history));
    } catch (e) {
      debugPrint('BoilerBloc stop: $e');
      timer = previous;
      emit(.errorMessage(timer, history, '$e'));
    }
  }

  FutureOr<void> _loadHistory(
    _LoadHistory event,
    Emitter<BoilerState> emit,
  ) async {
    try {
      history = await getEntityHistoryUseCase(entityId);
      emit(.loaded(timer, history));
    } catch (e) {
      debugPrint('BoilerBloc history: $e');
      emit(.errorMessage(timer, history, '$e'));
    }
  }

  void _turnedOff(_TurnedOff event, Emitter<BoilerState> emit) {
    if (timer == null) return;
    timer = null;
    emit(.loaded(timer, history));
  }
}
