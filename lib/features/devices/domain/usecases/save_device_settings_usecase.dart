import '../../data/models/device_settings_model.dart';
import '../repositories/devices_repository.dart';

class SaveDeviceSettingsUseCase {
  final DevicesRepository repository;
  SaveDeviceSettingsUseCase(this.repository);

  Future<void> call(DeviceSettingsModel settings) =>
      repository.saveSettings(settings);
}
