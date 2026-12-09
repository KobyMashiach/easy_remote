import '../../data/models/device_settings_model.dart';
import '../repositories/devices_repository.dart';

class GetDeviceSettingsUseCase {
  final DevicesRepository repository;
  GetDeviceSettingsUseCase(this.repository);

  Future<Map<String, DeviceSettingsModel>> call() => repository.getSettings();
}
