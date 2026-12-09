import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../devices/domain/repositories/devices_repository.dart';
import '../../data/models/widget_config_model.dart';
import '../../domain/repositories/home_widgets_repository.dart';
import '../../domain/usecases/get_widget_config_usecase.dart';
import '../../domain/usecases/save_widget_config_usecase.dart';
import '../../domain/usecases/sync_widgets_usecase.dart';

part 'home_widgets_bloc.freezed.dart';

@freezed
sealed class HomeWidgetsEvent with _$HomeWidgetsEvent {
  const factory HomeWidgetsEvent.init() = _Init;
  const factory HomeWidgetsEvent.save(WidgetConfigModel config) = _Save;
  const factory HomeWidgetsEvent.sync() = _Sync;
}

@freezed
sealed class HomeWidgetsState with _$HomeWidgetsState {
  const factory HomeWidgetsState.initial(WidgetConfigModel config) = Initial;
  const factory HomeWidgetsState.loaded(WidgetConfigModel config) = Loaded;
  const factory HomeWidgetsState.saved(WidgetConfigModel config) = Saved;
  const factory HomeWidgetsState.errorMessage(
    WidgetConfigModel config,
    String error,
  ) = ErrorMessage;
}

/// Keeps the home-screen widgets in step with the house: whenever a device
/// they show changes state, the snapshot is rewritten (debounced, so a
/// burst of changes is one write).
class HomeWidgetsBloc extends Bloc<HomeWidgetsEvent, HomeWidgetsState> {
  WidgetConfigModel config = const WidgetConfigModel();

  final DevicesRepository devicesRepository;
  final GetWidgetConfigUseCase getWidgetConfigUseCase;
  final SaveWidgetConfigUseCase saveWidgetConfigUseCase;
  final SyncWidgetsUseCase syncWidgetsUseCase;

  StreamSubscription<Object?>? _changes;
  StreamSubscription<void>? _ready;
  Timer? _debounce;

  HomeWidgetsBloc({
    required this.devicesRepository,
    required this.getWidgetConfigUseCase,
    required this.saveWidgetConfigUseCase,
    required this.syncWidgetsUseCase,
  }) : super(const HomeWidgetsState.initial(WidgetConfigModel())) {
    on<_Init>(_init);
    on<_Save>(_save);
    on<_Sync>(_sync);
  }

  factory HomeWidgetsBloc.fromContext(BuildContext context) {
    final repository = context.read<HomeWidgetsRepository>();
    return HomeWidgetsBloc(
      devicesRepository: context.read<DevicesRepository>(),
      getWidgetConfigUseCase: GetWidgetConfigUseCase(repository),
      saveWidgetConfigUseCase: SaveWidgetConfigUseCase(repository),
      syncWidgetsUseCase: SyncWidgetsUseCase(repository),
    );
  }

  Set<String> get _watched => {
    ...config.listEntityIds,
    ...config.gridEntityIds,
    ?config.singleEntityId,
  };

  void _scheduleSync() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), () => add(const .sync()));
  }

  FutureOr<void> _init(_Init event, Emitter<HomeWidgetsState> emit) async {
    config = await getWidgetConfigUseCase();
    emit(.loaded(config));
    _changes ??= devicesRepository.changes
        .where((e) => _watched.contains(e.entityId))
        .listen((_) => _scheduleSync());
    _ready ??= devicesRepository.onReady.listen((_) => _scheduleSync());
  }

  FutureOr<void> _save(_Save event, Emitter<HomeWidgetsState> emit) async {
    try {
      config = event.config;
      await saveWidgetConfigUseCase(config);
      emit(.saved(config));
    } catch (e) {
      debugPrint('HomeWidgetsBloc save: $e');
      emit(.errorMessage(config, '$e'));
    }
  }

  FutureOr<void> _sync(_Sync event, Emitter<HomeWidgetsState> emit) async {
    if (_watched.isEmpty) return;
    try {
      await syncWidgetsUseCase(config);
    } catch (e) {
      debugPrint('HomeWidgetsBloc sync: $e');
    }
  }

  @override
  Future<void> close() async {
    _debounce?.cancel();
    await _changes?.cancel();
    await _ready?.cancel();
    return super.close();
  }
}
