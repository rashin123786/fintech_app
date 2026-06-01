import 'package:fintech_app/core/storage/secure_storage_service.dart';

abstract class AuthDataSource {
  Future<void> saveSession(String userId);
  Future<String?> getSession();
  Future<void> clearSession();
}

class AuthDataSourceImpl implements AuthDataSource {
  final SecureStorageService storage;

  AuthDataSourceImpl(this.storage);

  @override
  Future<void> saveSession(String userId) async {
    await storage.saveSession(userId);
  }

  @override
  Future<String?> getSession() async {
    return await storage.getSession();
  }

  @override
  Future<void> clearSession() async {
    await storage.clearSession();
  }
}
