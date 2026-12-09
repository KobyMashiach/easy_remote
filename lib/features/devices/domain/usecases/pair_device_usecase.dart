import '../repositories/devices_repository.dart';

class PairDeviceUseCase {
  final DevicesRepository repository;
  PairDeviceUseCase(this.repository);

  Future<void> zigbee() => repository.permitZigbeeJoin();

  Future<void> matter(String code) => repository.commissionMatter(code);

  Future<void> call(String code) => matter(code);
}
