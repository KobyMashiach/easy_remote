import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../connection/data/models/server_config_model.dart';
import '../../domain/repositories/home_share_repository.dart';
import '../../domain/usecases/create_share_code_usecase.dart';
import '../../domain/usecases/join_home_usecase.dart';

part 'home_share_bloc.freezed.dart';

@freezed
sealed class HomeShareEvent with _$HomeShareEvent {
  const factory HomeShareEvent.createCode() = _CreateCode;
  const factory HomeShareEvent.join(String text) = _Join;
}

@freezed
sealed class HomeShareState with _$HomeShareState {
  const factory HomeShareState.initial() = Initial;
  const factory HomeShareState.loading() = Loading;
  const factory HomeShareState.code(String code) = Code;

  /// The shared home's layout is in place; its connection is next.
  const factory HomeShareState.joined(ServerConfigModel config) = Joined;
  const factory HomeShareState.errorMessage(String error) = ErrorMessage;
}

class HomeShareBloc extends Bloc<HomeShareEvent, HomeShareState> {
  final CreateShareCodeUseCase createShareCodeUseCase;
  final JoinHomeUseCase joinHomeUseCase;

  HomeShareBloc({
    required this.createShareCodeUseCase,
    required this.joinHomeUseCase,
  }) : super(const HomeShareState.initial()) {
    on<_CreateCode>(_createCode);
    on<_Join>(_join);
  }

  factory HomeShareBloc.fromContext(BuildContext context) {
    final repository = context.read<HomeShareRepository>();
    return HomeShareBloc(
      createShareCodeUseCase: CreateShareCodeUseCase(repository),
      joinHomeUseCase: JoinHomeUseCase(repository),
    );
  }

  FutureOr<void> _createCode(
    _CreateCode event,
    Emitter<HomeShareState> emit,
  ) async {
    emit(const .loading());
    try {
      emit(.code(await createShareCodeUseCase()));
    } catch (e) {
      debugPrint('HomeShareBloc createCode: $e');
      emit(.errorMessage('$e'));
    }
  }

  FutureOr<void> _join(_Join event, Emitter<HomeShareState> emit) async {
    emit(const .loading());
    try {
      emit(.joined((await joinHomeUseCase(event.text)).config));
    } catch (e) {
      debugPrint('HomeShareBloc join: $e');
      emit(.errorMessage('$e'));
    }
  }
}
