import '../../data/models/widget_config_model.dart';
import '../repositories/home_widgets_repository.dart';

class SaveWidgetConfigUseCase {
  final HomeWidgetsRepository repository;
  SaveWidgetConfigUseCase(this.repository);

  Future<void> call(WidgetConfigModel config) async {
    await repository.saveConfig(config);
    await repository.sync(config);
  }
}
