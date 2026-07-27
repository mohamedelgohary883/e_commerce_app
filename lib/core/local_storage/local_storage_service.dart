import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorageService {
  Future<void> saveToken(String token);
  String? getToken();
  Future<void> clearToken();
  Future<void> saveUserName(String name);
  String? getUserName();
  Future<void> setOnboardingSeen();
  bool isOnboardingSeen();
}

class LocalStorageServiceImpl implements LocalStorageService {
  final SharedPreferences prefs;
  LocalStorageServiceImpl(this.prefs);

  static const _tokenKey = 'auth_token';
  static const _onboardingKey = 'onboarding_seen';

  @override
  Future<void> saveToken(String token) => prefs.setString(_tokenKey, token);
  @override
  @override
  String? getToken() => prefs.getString(_tokenKey);

  @override
  Future<void> clearToken() => prefs.remove(_tokenKey);

  @override
  Future<void> setOnboardingSeen() => prefs.setBool(_onboardingKey, true);

  @override
  bool isOnboardingSeen() => prefs.getBool(_onboardingKey) ?? false;

  static const _userNameKey = 'user_name';

  @override
  Future<void> saveUserName(String name) => prefs.setString(_userNameKey, name);

  @override
  String? getUserName() => prefs.getString(_userNameKey);
}
