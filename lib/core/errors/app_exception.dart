enum AppErrorType {
  notConfigured,
  unreachable,
  unauthorized,
  timeout,
  serverError,
  invalidResponse,

  /// The active backend cannot do this (Smart Life without Home Assistant).
  notSupported,
  unknown,
}

class AppException implements Exception {
  final AppErrorType type;
  final String message;

  const AppException(this.type, {this.message = ''});

  @override
  String toString() => 'AppException($type): $message';
}
