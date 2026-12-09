import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/smart_scene.dart';
import '../../domain/repositories/scenes_repository.dart';
import '../../domain/usecases/delete_scene_usecase.dart';
import '../../domain/usecases/get_scenes_usecase.dart';
import '../../domain/usecases/run_scene_usecase.dart';
import '../../domain/usecases/save_scene_usecase.dart';
import '../../domain/usecases/toggle_scene_usecase.dart';

part 'scenes_bloc.freezed.dart';

@freezed
sealed class ScenesEvent with _$ScenesEvent {
  const factory ScenesEvent.init() = _Init;
  const factory ScenesEvent.save(SmartScene scene) = _Save;
  const factory ScenesEvent.delete(SmartScene scene) = _Delete;
  const factory ScenesEvent.setEnabled(SmartScene scene, bool enabled) =
      _SetEnabled;
  const factory ScenesEvent.run(SmartScene scene) = _Run;
}

@freezed
sealed class ScenesState with _$ScenesState {
  const factory ScenesState.initial(List<SmartScene> scenes) = Initial;
  const factory ScenesState.loading(List<SmartScene> scenes) = Loading;
  const factory ScenesState.loaded(List<SmartScene> scenes) = Loaded;
  const factory ScenesState.saved(List<SmartScene> scenes) = Saved;
  const factory ScenesState.ran(List<SmartScene> scenes) = Ran;
  const factory ScenesState.errorMessage(
    List<SmartScene> scenes,
    String error,
  ) = ErrorMessage;
}

class ScenesBloc extends Bloc<ScenesEvent, ScenesState> {
  List<SmartScene> scenes = [];

  final GetScenesUseCase getScenesUseCase;
  final SaveSceneUseCase saveSceneUseCase;
  final DeleteSceneUseCase deleteSceneUseCase;
  final ToggleSceneUseCase toggleSceneUseCase;
  final RunSceneUseCase runSceneUseCase;

  ScenesBloc({
    required this.getScenesUseCase,
    required this.saveSceneUseCase,
    required this.deleteSceneUseCase,
    required this.toggleSceneUseCase,
    required this.runSceneUseCase,
  }) : super(const ScenesState.initial([])) {
    on<_Init>(_init);
    on<_Save>(_save);
    on<_Delete>(_delete);
    on<_SetEnabled>(_setEnabled);
    on<_Run>(_run);
  }

  factory ScenesBloc.fromContext(BuildContext context) {
    final repository = context.read<ScenesRepository>();
    return ScenesBloc(
      getScenesUseCase: GetScenesUseCase(repository),
      saveSceneUseCase: SaveSceneUseCase(repository),
      deleteSceneUseCase: DeleteSceneUseCase(repository),
      toggleSceneUseCase: ToggleSceneUseCase(repository),
      runSceneUseCase: RunSceneUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<ScenesState> emit) async {
    emit(.loading(scenes));
    try {
      scenes = await getScenesUseCase();
      emit(.loaded(scenes));
    } catch (e) {
      debugPrint('ScenesBloc init: $e');
      emit(.errorMessage(scenes, '$e'));
    }
  }

  FutureOr<void> _save(_Save event, Emitter<ScenesState> emit) async {
    emit(.loading(scenes));
    try {
      await saveSceneUseCase(event.scene);
      final index = scenes.indexWhere((s) => s.id == event.scene.id);
      scenes = [...scenes];
      if (index < 0) {
        scenes.add(event.scene);
      } else {
        scenes[index] = event.scene;
      }
      emit(.saved(scenes));
    } catch (e) {
      debugPrint('ScenesBloc save: $e');
      emit(.errorMessage(scenes, '$e'));
    }
  }

  FutureOr<void> _delete(_Delete event, Emitter<ScenesState> emit) async {
    final previous = scenes;
    scenes = scenes.where((s) => s.id != event.scene.id).toList();
    emit(.loaded(scenes));
    try {
      await deleteSceneUseCase(event.scene);
    } catch (e) {
      debugPrint('ScenesBloc delete: $e');
      scenes = previous;
      emit(.errorMessage(scenes, '$e'));
    }
  }

  FutureOr<void> _setEnabled(
    _SetEnabled event,
    Emitter<ScenesState> emit,
  ) async {
    final previous = scenes;
    scenes = [
      for (final s in scenes)
        s.id == event.scene.id ? s.copyWith(enabled: event.enabled) : s,
    ];
    emit(.loaded(scenes));
    try {
      await toggleSceneUseCase(event.scene, event.enabled);
    } catch (e) {
      debugPrint('ScenesBloc toggle: $e');
      scenes = previous;
      emit(.errorMessage(scenes, '$e'));
    }
  }

  FutureOr<void> _run(_Run event, Emitter<ScenesState> emit) async {
    try {
      await runSceneUseCase(event.scene);
      emit(.ran(scenes));
      emit(.loaded(scenes));
    } catch (e) {
      debugPrint('ScenesBloc run: $e');
      emit(.errorMessage(scenes, '$e'));
    }
  }
}
