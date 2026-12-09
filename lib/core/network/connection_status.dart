import 'package:flutter/foundation.dart';

enum HaConnectionState { disconnected, connecting, connected, authFailed }

class HaConnectionStatus {
  final HaConnectionState state;
  final String? activeBaseUrl;
  final bool isRemote;

  const HaConnectionStatus({
    required this.state,
    this.activeBaseUrl,
    this.isRemote = false,
  });

  static const disconnected = HaConnectionStatus(
    state: HaConnectionState.disconnected,
  );
}

class ConnectionStatusService {
  static final ConnectionStatusService _instance = ConnectionStatusService._();
  factory ConnectionStatusService() => _instance;
  ConnectionStatusService._();

  final ValueNotifier<HaConnectionStatus> status = ValueNotifier(
    HaConnectionStatus.disconnected,
  );
}
