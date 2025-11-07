import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/constants.dart';

/// Secure service for managing sensitive local storage using FlutterSecureStorage.
/// This service provides encrypted storage for authentication tokens and other sensitive data.
class SecureCacheService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );

  static Future<void> setToken(String token) async {
    await _storage.write(
      key: AppConstants.authTokenKey,
      value: token,
    );
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.authTokenKey);
  }

  static Future<void> clearToken() async {
    await _storage.delete(key: AppConstants.authTokenKey);
  }

  static Future<void> setString(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> getString(String key) async {
    return await _storage.read(key: key);
  }

  static Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }
}