import '../repositories/devices_repository.dart';

class CallServiceUseCase {
  final DevicesRepository repository;
  CallServiceUseCase(this.repository);

  Future<void> call(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  }) => repository.callService(domain, service, entityId: entityId, data: data);
}
