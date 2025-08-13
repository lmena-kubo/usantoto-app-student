import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {

  static final SecureStorage _instance = SecureStorage._internal();

  factory SecureStorage() {
    return _instance;
  }

  SecureStorage._internal();

  final _secureStorage = const FlutterSecureStorage();

  static const _authTokenKey = 'authToken';
  static const _accessTokenKey = 'accessToken';
  static const _dataUser = 'dataUser';

  Future<void> deleteAll() async {
    await _secureStorage.deleteAll();
  }
  Future<void> saveAuthToken(String token) async {
    await _secureStorage.write(key: _authTokenKey, value: token);
  }
  Future<String> readAuthToken() async {
    return await _secureStorage.read(key: _authTokenKey) ?? '';
  }
  Future<void> deleteUserToken() async {
    await _secureStorage.delete(key: _authTokenKey);
  }

  Future<void> saveDataUser(String token) async {
    await _secureStorage.write(key: _dataUser, value: token);
  }
  Future<String> readDataUser() async {
    return await _secureStorage.read(key: _dataUser) ?? '';
  }

  Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(key: _accessTokenKey, value: token);
  }
  Future<String> readAccessToken() async {
    return await _secureStorage.read(key: _accessTokenKey) ?? '';
  }

}
