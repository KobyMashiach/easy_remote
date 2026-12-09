import '../../data/models/dashboard_card_model.dart';
import '../repositories/dashboard_repository.dart';

class SaveCardsUseCase {
  final DashboardRepository repository;
  SaveCardsUseCase(this.repository);

  Future<void> call(List<DashboardCardModel> cards) =>
      repository.saveCards(cards);
}
