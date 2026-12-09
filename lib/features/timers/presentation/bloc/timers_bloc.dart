import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/timer_rule.dart';
import '../../domain/repositories/timers_repository.dart';
import '../../domain/usecases/delete_timer_usecase.dart';
import '../../domain/usecases/get_timers_usecase.dart';
import '../../domain/usecases/save_timer_usecase.dart';
import '../../domain/usecases/toggle_timer_usecase.dart';

part 'timers_bloc.freezed.dart';

@freezed
sealed class TimersEvent with _$TimersEvent {
  const factory TimersEvent.init() = _Init;
  const factory TimersEvent.save(TimerRule rule, {String? deviceName}) = _Save;
  const factory TimersEvent.delete(TimerRule rule) = _Delete;
  const factory TimersEvent.setEnabled(TimerRule rule, bool enabled) =
      _SetEnabled;
}

@freezed
sealed class TimersState with _$TimersState {
  const factory TimersState.initial(List<TimerRule> timers) = Initial;
  const factory TimersState.loading(List<TimerRule> timers) = Loading;
  const factory TimersState.loaded(List<TimerRule> timers) = Loaded;
  const factory TimersState.saved(List<TimerRule> timers) = Saved;
  const factory TimersState.errorMessage(List<TimerRule> timers, String error) =
      ErrorMessage;
}

class TimersBloc extends Bloc<TimersEvent, TimersState> {
  /// Null: every device's timers (the timers page).
  final String? entityId;
  List<TimerRule> timers = [];

  final GetTimersUseCase getTimersUseCase;
  final SaveTimerUseCase saveTimerUseCase;
  final DeleteTimerUseCase deleteTimerUseCase;
  final ToggleTimerUseCase toggleTimerUseCase;

  TimersBloc({
    required this.entityId,
    required this.getTimersUseCase,
    required this.saveTimerUseCase,
    required this.deleteTimerUseCase,
    required this.toggleTimerUseCase,
  }) : super(const TimersState.initial([])) {
    on<_Init>(_init);
    on<_Save>(_save);
    on<_Delete>(_delete);
    on<_SetEnabled>(_setEnabled);
  }

  factory TimersBloc.fromContext(BuildContext context, String? entityId) {
    final repository = context.read<TimersRepository>();
    return TimersBloc(
      entityId: entityId,
      getTimersUseCase: GetTimersUseCase(repository),
      saveTimerUseCase: SaveTimerUseCase(repository),
      deleteTimerUseCase: DeleteTimerUseCase(repository),
      toggleTimerUseCase: ToggleTimerUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<TimersState> emit) async {
    emit(.loading(timers));
    try {
      timers = await getTimersUseCase(entityId);
      emit(.loaded(timers));
    } catch (e) {
      debugPrint('TimersBloc init: $e');
      emit(.errorMessage(timers, '$e'));
    }
  }

  FutureOr<void> _save(_Save event, Emitter<TimersState> emit) async {
    emit(.loading(timers));
    try {
      await saveTimerUseCase(event.rule, deviceName: event.deviceName);
      timers = [...timers.where((t) => t.id != event.rule.id), event.rule];
      emit(.saved(timers));
    } catch (e) {
      debugPrint('TimersBloc save: $e');
      emit(.errorMessage(timers, '$e'));
    }
  }

  FutureOr<void> _delete(_Delete event, Emitter<TimersState> emit) async {
    final previous = timers;
    timers = timers.where((t) => t.id != event.rule.id).toList();
    emit(.loaded(timers));
    try {
      await deleteTimerUseCase(event.rule);
    } catch (e) {
      debugPrint('TimersBloc delete: $e');
      timers = previous;
      emit(.errorMessage(timers, '$e'));
    }
  }

  FutureOr<void> _setEnabled(
    _SetEnabled event,
    Emitter<TimersState> emit,
  ) async {
    final previous = timers;
    timers = [
      for (final t in timers)
        t.id == event.rule.id ? t.copyWith(enabled: event.enabled) : t,
    ];
    emit(.loaded(timers));
    try {
      await toggleTimerUseCase(event.rule, event.enabled);
    } catch (e) {
      debugPrint('TimersBloc toggle: $e');
      timers = previous;
      emit(.errorMessage(timers, '$e'));
    }
  }
}
