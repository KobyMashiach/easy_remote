import '../../data/models/widget_config_model.dart';
import '../repositories/home_widgets_repository.dart';

class SyncWidgetsUseCase {
  final HomeWidgetsRepository repository;
  SyncWidgetsUseCase(this.repository);

  Future<void> call(WidgetConfigModel config) => repository.sync(config);
}
