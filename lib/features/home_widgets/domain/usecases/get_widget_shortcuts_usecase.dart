import '../entities/widget_shortcuts_entity.dart';
import '../repositories/home_widgets_repository.dart';

class GetWidgetShortcutsUseCase {
  final HomeWidgetsRepository repository;
  GetWidgetShortcutsUseCase(this.repository);

  Future<WidgetShortcutsEntity> call() => repository.getShortcuts();
}
