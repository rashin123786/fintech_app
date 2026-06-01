import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  static const beneficiaryKey = "beneficiaries";

  Future<void> saveBeneficiaries(String data) async {
    await storage.write(key: beneficiaryKey, value: data);
  }

  Future<String?> getBeneficiaries() async {
    return await storage.read(key: beneficiaryKey);
  }

  //session
  static const sessionKey = "user_session";
  Future<void> saveSession(String userId) async {
    await storage.write(key: sessionKey, value: userId);
  }

  Future<String?> getSession() async {
    return await storage.read(key: sessionKey);
  }

  Future<void> clearSession() async {
    await storage.delete(key: sessionKey);
  }
}
