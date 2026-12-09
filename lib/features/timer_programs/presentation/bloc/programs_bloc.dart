import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/timer_program.dart';
import '../../domain/repositories/timer_programs_repository.dart';
import '../../domain/usecases/delete_program_usecase.dart';
import '../../domain/usecases/get_programs_usecase.dart';
import '../../domain/usecases/save_program_usecase.dart';
import '../../domain/usecases/toggle_program_usecase.dart';

part 'programs_bloc.freezed.dart';

@freezed
sealed class ProgramsEvent with _$ProgramsEvent {
  const factory ProgramsEvent.init() = _Init;
  const factory ProgramsEvent.save(
    TimerProgram program, {
    @Default({}) Map<String, String> deviceNames,
  }) = _Save;
  const factory ProgramsEvent.delete(TimerProgram program) = _Delete;
  const factory ProgramsEvent.setEnabled(TimerProgram program, bool enabled) =
      _SetEnabled;
}

@freezed
sealed class ProgramsState with _$ProgramsState {
  const factory ProgramsState.initial(List<TimerProgram> programs) = Initial;
  const factory ProgramsState.loading(List<TimerProgram> programs) = Loading;
  const factory ProgramsState.loaded(List<TimerProgram> programs) = Loaded;
  const factory ProgramsState.saved(List<TimerProgram> programs) = Saved;
  const factory ProgramsState.errorMessage(
    List<TimerProgram> programs,
    String error,
  ) = ErrorMessage;
}

class ProgramsBloc extends Bloc<ProgramsEvent, ProgramsState> {
  List<TimerProgram> programs = [];

  final GetProgramsUseCase getProgramsUseCase;
  final SaveProgramUseCase saveProgramUseCase;
  final DeleteProgramUseCase deleteProgramUseCase;
  final ToggleProgramUseCase toggleProgramUseCase;

  ProgramsBloc({
    required this.getProgramsUseCase,
    required this.saveProgramUseCase,
    required this.deleteProgramUseCase,
    required this.toggleProgramUseCase,
  }) : super(const ProgramsState.initial([])) {
    on<_Init>(_init);
    on<_Save>(_save);
    on<_Delete>(_delete);
    on<_SetEnabled>(_setEnabled);
  }

  factory ProgramsBloc.fromContext(BuildContext context) {
    final repository = context.read<TimerProgramsRepository>();
    return ProgramsBloc(
      getProgramsUseCase: GetProgramsUseCase(repository),
      saveProgramUseCase: SaveProgramUseCase(repository),
      deleteProgramUseCase: DeleteProgramUseCase(repository),
      toggleProgramUseCase: ToggleProgramUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<ProgramsState> emit) async {
    emit(.loading(programs));
    try {
      programs = await getProgramsUseCase();
      emit(.loaded(programs));
    } catch (e) {
      debugPrint('ProgramsBloc init: $e');
      emit(.errorMessage(programs, '$e'));
    }
  }

  void _replace(TimerProgram p) {
    final i = programs.indexWhere((x) => x.id == p.id);
    programs = i < 0
        ? [...programs, p]
        : [...programs.take(i), p, ...programs.skip(i + 1)];
  }

  FutureOr<void> _save(_Save event, Emitter<ProgramsState> emit) async {
    emit(.loading(programs));
    try {
      _replace(
        await saveProgramUseCase(
          event.program,
          deviceNames: event.deviceNames,
        ),
      );
      emit(.saved(programs));
    } catch (e) {
      debugPrint('ProgramsBloc save: $e');
      emit(.errorMessage(programs, '$e'));
    }
  }

  FutureOr<void> _delete(_Delete event, Emitter<ProgramsState> emit) async {
    final previous = programs;
    programs = programs.where((p) => p.id != event.program.id).toList();
    emit(.loaded(programs));
    try {
      await deleteProgramUseCase(event.program);
    } catch (e) {
      debugPrint('ProgramsBloc delete: $e');
      programs = previous;
      emit(.errorMessage(programs, '$e'));
    }
  }

  FutureOr<void> _setEnabled(
    _SetEnabled event,
    Emitter<ProgramsState> emit,
  ) async {
    final previous = programs;
    _replace(event.program.copyWith(enabled: event.enabled));
    emit(.loaded(programs));
    try {
      _replace(await toggleProgramUseCase(event.program, event.enabled));
      emit(.loaded(programs));
    } catch (e) {
      debugPrint('ProgramsBloc toggle: $e');
      programs = previous;
      emit(.errorMessage(programs, '$e'));
    }
  }
}
