import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorageService {
  Future<void> setOnboardingSeen();
  bool isOnboardingSeen();
}

class LocalStorageServiceImpl implements LocalStorageService {
  final SharedPreferences prefs;
  LocalStorageServiceImpl(this.prefs);

  static const _onboardingKey = 'onboarding_seen';

  @override
  Future<void> setOnboardingSeen() => prefs.setBool(_onboardingKey, true);

  @override
  bool isOnboardingSeen() => prefs.getBool(_onboardingKey) ?? false;
}
