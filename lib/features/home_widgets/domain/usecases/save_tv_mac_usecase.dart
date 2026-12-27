import '../repositories/home_widgets_repository.dart';

class SaveTvMacUseCase {
  final HomeWidgetsRepository repository;
  SaveTvMacUseCase(this.repository);

  /// [mac] as `AA:BB:CC:DD:EE:FF`; null removes it.
  Future<void> call(String? mac) => repository.saveTvMac(mac);
}
