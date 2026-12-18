import '../repositories/home_widgets_repository.dart';

class SaveTami4TokenUseCase {
  final HomeWidgetsRepository repository;
  SaveTami4TokenUseCase(this.repository);

  /// Null removes the token.
  Future<void> call(String? refreshToken) =>
      repository.saveTami4Token(refreshToken);
}
