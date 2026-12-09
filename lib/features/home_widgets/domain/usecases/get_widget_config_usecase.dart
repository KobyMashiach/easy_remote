import '../../data/models/widget_config_model.dart';
import '../repositories/home_widgets_repository.dart';

class GetWidgetConfigUseCase {
  final HomeWidgetsRepository repository;
  GetWidgetConfigUseCase(this.repository);

  Future<WidgetConfigModel> call() => repository.getConfig();
}
