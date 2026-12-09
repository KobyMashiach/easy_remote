import '../../../devices/domain/repositories/devices_repository.dart';

/// Adds a device that another controller (Google Home, Apple Home) shares
/// over Matter: the pairing code from that app is commissioned by HA's
/// Matter server over the network.
class ShareMatterDeviceUseCase {
  final DevicesRepository repository;
  ShareMatterDeviceUseCase(this.repository);

  Future<void> call(String code) =>
      repository.commissionMatter(code.replaceAll(RegExp(r'[\s-]'), ''));
}
