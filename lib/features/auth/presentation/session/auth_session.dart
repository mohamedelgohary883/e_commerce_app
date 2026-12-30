import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:flutter/foundation.dart';

/// Reactive signed-in signal used by guest gating, profile, cart and favorites.
class AuthSession {
  AuthSession._();

  static final AuthSession instance = AuthSession._();

  /// Bumps whenever [refresh] sees a different session state.
  final ValueNotifier<bool> signedIn = ValueNotifier<bool>(false);

  bool get isSignedIn {
    if (!getIt.isRegistered<AuthRepo>()) return false;
    return getIt<AuthRepo>().isSignedIn;
  }

  /// Call after login, logout, or a session reload from Splash.
  void refresh() {
    signedIn.value = isSignedIn;
  }
}
