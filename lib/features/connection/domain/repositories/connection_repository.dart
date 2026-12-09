import '../../data/models/server_config_model.dart';
import '../entities/discovered_server.dart';
import '../entities/sign_in_result.dart';

abstract class ConnectionRepository {
  Future<ServerConfigModel?> getConfig();

  /// Probes the server; throws an AppException when no URL answers or the
  /// token is refused. Saves and connects only once it succeeds.
  Future<void> saveAndConnect(ServerConfigModel config);

  /// Connects with the stored config, if there is one.
  Future<bool> connectStored();

  Future<void> disconnect();

  /// Home Assistant servers on this network (usually exactly one).
  Future<List<DiscoveredServer>> discoverServers();

  /// Signs in with the user's Home Assistant username and password, creates
  /// a long-lived token for the app, and connects with it.
  Future<SignInResult> signIn(String baseUrl, String username, String password);

  /// Finishes a sign-in that asked for the two-factor code.
  Future<SignInResult> submitCode(String baseUrl, String flowId, String code);
}
