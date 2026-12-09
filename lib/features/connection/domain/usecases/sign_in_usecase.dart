import '../entities/sign_in_result.dart';
import '../repositories/connection_repository.dart';

class SignInUseCase {
  final ConnectionRepository repository;
  SignInUseCase(this.repository);

  Future<SignInResult> call(String baseUrl, String username, String password) =>
      repository.signIn(baseUrl, username, password);
}
