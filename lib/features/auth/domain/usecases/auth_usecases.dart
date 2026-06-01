import 'package:fintech_app/features/auth/domain/repositories/auth_repo.dart';

class AuthUsecases {
  final AuthRepository repository;

  AuthUsecases(this.repository);
  Future<void> saveSession(String userId) {
    return repository.saveSession(userId);
  }

  Future<String?> getSession() {
    return repository.getSession();
  }

  Future<void> logout() {
    return repository.logout();
  }
}
