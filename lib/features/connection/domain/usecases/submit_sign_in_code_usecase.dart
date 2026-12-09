import '../entities/sign_in_result.dart';
import '../repositories/connection_repository.dart';

class SubmitSignInCodeUseCase {
  final ConnectionRepository repository;
  SubmitSignInCodeUseCase(this.repository);

  Future<SignInResult> call(String baseUrl, String flowId, String code) =>
      repository.submitCode(baseUrl, flowId, code);
}
