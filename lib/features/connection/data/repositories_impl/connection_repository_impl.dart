import '../../../../core/backend/active_backend.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/home_widgets/home_widget_store.dart';
import '../../../../core/tuya/tuya_home.dart';
import '../../../../core/network/ha_credentials.dart';
import '../../../../core/network/ha_websocket_client.dart';
import '../../../../core/network/http_calls.dart';
import '../../../../core/network/url_resolver.dart';
import '../../domain/repositories/connection_repository.dart';
import '../../domain/entities/discovered_server.dart';
import '../../domain/entities/sign_in_result.dart';
import '../datasources/connection_local_data_source.dart';
import '../datasources/ha_auth_remote_data_source.dart';
import '../datasources/server_discovery_data_source.dart';
import '../models/server_config_model.dart';

class ConnectionRepositoryImpl implements ConnectionRepository {
  final ConnectionLocalDataSource localDataSource;
  final UrlResolver resolver;
  final HaWebSocketClient webSocket;
  final HttpCalls http;
  final ServerDiscoveryDataSource discovery;
  final HaAuthRemoteDataSource auth;
  final TuyaHome tuya;

  ConnectionRepositoryImpl({
    required this.discovery,
    required this.auth,
    required this.tuya,
    required this.localDataSource,
    required this.resolver,
    required this.webSocket,
    required this.http,
  });

  @override
  Future<ServerConfigModel?> getConfig() => localDataSource.getConfig();

  @override
  Future<void> saveAndConnect(ServerConfigModel config) async {
    if (config.isTuya) {
      // The keys work and the Smart Life account is linked to the project.
      final count = await tuya.verify(config.toTuyaCredentials());
      if (count == 0) {
        throw const AppException(
          AppErrorType.notConfigured,
          message: 'tuya:nodevices',
        );
      }
    } else {
      final credentials = config.toCredentials();
      resolver.invalidate();
      await resolver.resolve(credentials);
    }
    await localDataSource.saveConfig(config);
    await _start(config);
  }

  @override
  Future<bool> connectStored() async {
    final config = await localDataSource.getConfig();
    if (config == null) return false;
    await _start(config);
    return true;
  }

  Future<void> _start(ServerConfigModel config) async {
    if (config.isTuya) {
      ActiveBackend.current.value = HomeBackend.tuya;
      await webSocket.stop();
      http.credentials = null;
      await HomeWidgetStore().saveTuya(config.toTuyaCredentials());
      await tuya.start(config.toTuyaCredentials());
      return;
    }
    ActiveBackend.current.value = HomeBackend.homeAssistant;
    if (tuya.isRunning) await tuya.stop();
    final credentials = config.toCredentials();
    http.credentials = credentials;
    await HomeWidgetStore().saveCredentials(credentials);
    await webSocket.start(credentials);
  }

  @override
  Future<void> disconnect() async {
    await webSocket.stop();
    if (tuya.isRunning) await tuya.stop();
    ActiveBackend.current.value = HomeBackend.homeAssistant;
    http.credentials = null;
    await localDataSource.clear();
    await HomeWidgetStore().saveCredentials(null);
  }

  @override
  Future<List<DiscoveredServer>> discoverServers() => discovery.discover();

  @override
  Future<SignInResult> signIn(
    String baseUrl,
    String username,
    String password,
  ) async => _finish(baseUrl, await auth.login(baseUrl, username, password));

  @override
  Future<SignInResult> submitCode(
    String baseUrl,
    String flowId,
    String code,
  ) async => _finish(baseUrl, await auth.submitMfa(baseUrl, flowId, code));

  Future<SignInResult> _finish(String baseUrl, LoginStep step) async {
    switch (step) {
      case LoginNeedsMfa(:final flowId):
        return SignInNeedsCode(flowId);
      case LoginCode(:final code):
        final token = await auth.createLongLivedToken(baseUrl, code);
        final external = await auth.externalUrl(baseUrl, token);
        await saveAndConnect(
          ServerConfigModel(
            localUrl: baseUrl,
            remoteUrl:
                external == null || HaCredentials.normalize(external) == baseUrl
                ? null
                : external,
            token: token,
          ),
        );
        return const SignInSucceeded();
    }
  }
}
