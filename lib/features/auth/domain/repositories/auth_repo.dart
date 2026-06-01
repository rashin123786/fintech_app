abstract class AuthRepository {
  Future<void> saveSession(String userId);
  Future<String?> getSession();
  Future<void> logout();
}
