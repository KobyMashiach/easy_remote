import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/models/server_config_model.dart';
import '../../domain/entities/discovered_server.dart';
import '../../domain/entities/sign_in_result.dart';
import '../../domain/repositories/connection_repository.dart';
import '../../domain/usecases/connect_stored_usecase.dart';
import '../../domain/usecases/disconnect_usecase.dart';
import '../../domain/usecases/discover_servers_usecase.dart';
import '../../domain/usecases/get_server_config_usecase.dart';
import '../../domain/usecases/save_server_config_usecase.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/submit_sign_in_code_usecase.dart';

part 'server_connection_bloc.freezed.dart';

@freezed
sealed class ServerConnectionEvent with _$ServerConnectionEvent {
  const factory ServerConnectionEvent.init() = _Init;
  const factory ServerConnectionEvent.save(ServerConfigModel config) = _Save;
  const factory ServerConnectionEvent.disconnect() = _Disconnect;
  const factory ServerConnectionEvent.discover() = _Discover;
  const factory ServerConnectionEvent.signIn({
    required String baseUrl,
    required String username,
    required String password,
  }) = _SignIn;
  const factory ServerConnectionEvent.submitCode(String code) = _SubmitCode;
}

@freezed
sealed class ServerConnectionState with _$ServerConnectionState {
  const factory ServerConnectionState.initial(ServerConfigModel? config) =
      Initial;
  const factory ServerConnectionState.loading(ServerConfigModel? config) =
      Loading;
  const factory ServerConnectionState.loaded(ServerConfigModel? config) =
      Loaded;

  /// Looking for Home Assistant on the home network.
  const factory ServerConnectionState.searching(ServerConfigModel? config) =
      Searching;
  const factory ServerConnectionState.discovered(
    ServerConfigModel? config,
    List<DiscoveredServer> servers,
  ) = Discovered;

  /// The account has two-factor authentication: ask for the code.
  const factory ServerConnectionState.needsCode(ServerConfigModel? config) =
      NeedsCode;
  const factory ServerConnectionState.errorMessage(
    ServerConfigModel? config,
    AppErrorType error,
    String message,
  ) = ErrorMessage;
}

class ServerConnectionBloc
    extends Bloc<ServerConnectionEvent, ServerConnectionState> {
  ServerConfigModel? config;

  final GetServerConfigUseCase getServerConfigUseCase;
  final SaveServerConfigUseCase saveServerConfigUseCase;
  final ConnectStoredUseCase connectStoredUseCase;
  final DisconnectUseCase disconnectUseCase;
  final DiscoverServersUseCase discoverServersUseCase;
  final SignInUseCase signInUseCase;
  final SubmitSignInCodeUseCase submitSignInCodeUseCase;

  /// The server and login flow of a sign-in waiting for its two-factor code.
  String? _pendingBaseUrl;
  String? _pendingFlowId;

  ServerConnectionBloc({
    required this.getServerConfigUseCase,
    required this.saveServerConfigUseCase,
    required this.connectStoredUseCase,
    required this.disconnectUseCase,
    required this.discoverServersUseCase,
    required this.signInUseCase,
    required this.submitSignInCodeUseCase,
  }) : super(const ServerConnectionState.initial(null)) {
    on<_Init>(_init);
    on<_Save>(_save);
    on<_Disconnect>(_disconnect);
    on<_Discover>(_discover);
    on<_SignIn>(_signIn);
    on<_SubmitCode>(_submitCode);
  }

  factory ServerConnectionBloc.fromContext(BuildContext context) {
    final repository = context.read<ConnectionRepository>();
    return ServerConnectionBloc(
      getServerConfigUseCase: GetServerConfigUseCase(repository),
      saveServerConfigUseCase: SaveServerConfigUseCase(repository),
      connectStoredUseCase: ConnectStoredUseCase(repository),
      disconnectUseCase: DisconnectUseCase(repository),
      discoverServersUseCase: DiscoverServersUseCase(repository),
      signInUseCase: SignInUseCase(repository),
      submitSignInCodeUseCase: SubmitSignInCodeUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<ServerConnectionState> emit) async {
    emit(.loading(config));
    try {
      config = await getServerConfigUseCase();
      emit(.loaded(config));
      // The websocket connects (and keeps retrying) in the background; the
      // dashboard shows cached cards meanwhile.
      if (config != null) unawaited(connectStoredUseCase());
    } catch (e) {
      debugPrint('ServerConnectionBloc init: $e');
      emit(.errorMessage(config, AppErrorType.unknown, '$e'));
    }
  }

  FutureOr<void> _save(_Save event, Emitter<ServerConnectionState> emit) async {
    emit(.loading(config));
    try {
      await saveServerConfigUseCase(event.config);
      config = event.config;
      emit(.loaded(config));
    } on AppException catch (e) {
      emit(.errorMessage(config, e.type, e.message));
    } catch (e) {
      debugPrint('ServerConnectionBloc save: $e');
      emit(.errorMessage(config, AppErrorType.unknown, '$e'));
    }
  }

  FutureOr<void> _disconnect(
    _Disconnect event,
    Emitter<ServerConnectionState> emit,
  ) async {
    await disconnectUseCase();
    config = null;
    emit(const .loaded(null));
  }

  FutureOr<void> _discover(
    _Discover event,
    Emitter<ServerConnectionState> emit,
  ) async {
    emit(.searching(config));
    try {
      emit(.discovered(config, await discoverServersUseCase()));
    } catch (e) {
      debugPrint('ServerConnectionBloc discover: $e');
      emit(.discovered(config, const []));
    }
  }

  FutureOr<void> _signIn(
    _SignIn event,
    Emitter<ServerConnectionState> emit,
  ) async {
    _pendingBaseUrl = event.baseUrl;
    _pendingFlowId = null;
    await _runSignIn(
      emit,
      () => signInUseCase(event.baseUrl, event.username, event.password),
    );
  }

  FutureOr<void> _submitCode(
    _SubmitCode event,
    Emitter<ServerConnectionState> emit,
  ) async {
    final baseUrl = _pendingBaseUrl;
    final flowId = _pendingFlowId;
    if (baseUrl == null || flowId == null) return;
    await _runSignIn(
      emit,
      () => submitSignInCodeUseCase(baseUrl, flowId, event.code),
    );
  }

  Future<void> _runSignIn(
    Emitter<ServerConnectionState> emit,
    Future<SignInResult> Function() attempt,
  ) async {
    emit(.loading(config));
    try {
      switch (await attempt()) {
        case SignInNeedsCode(:final flowId):
          _pendingFlowId = flowId;
          emit(.needsCode(config));
        case SignInSucceeded():
          _pendingBaseUrl = null;
          _pendingFlowId = null;
          config = await getServerConfigUseCase();
          emit(.loaded(config));
      }
    } on AppException catch (e) {
      emit(.errorMessage(config, e.type, e.message));
    } catch (e) {
      debugPrint('ServerConnectionBloc signIn: $e');
      emit(.errorMessage(config, AppErrorType.unknown, '$e'));
    }
  }
}
