import 'package:firebase_auth/firebase_auth.dart';

/// Maps Firebase Auth error codes to clear, user-facing English messages.
String mapFirebaseAuthError(FirebaseAuthException exception) {
  switch (exception.code) {
    case 'invalid-email':
      return 'Please enter a valid email address.';
    case 'wrong-password':
    case 'auth/wrong-password':
      return 'Incorrect password. Please try again.';
    case 'user-not-found':
    case 'auth/user-not-found':
      return 'No account found with this email address.';
    case 'email-already-in-use':
    case 'auth/email-already-in-use':
      return 'An account with this email already exists. Please sign in instead.';
    case 'weak-password':
    case 'auth/weak-password':
      return 'Your password is too weak. Please choose a stronger password.';
    case 'network-request-failed':
    case 'auth/network-request-failed':
      return 'Network error. Please check your internet connection and try again.';
    case 'invalid-credential':
    case 'auth/invalid-credential':
    case 'invalid-login-credentials':
    case 'auth/invalid-login-credentials':
      return 'Incorrect email or password. Please try again.';
    case 'user-disabled':
    case 'auth/user-disabled':
      return 'This account has been disabled. Please contact support.';
    case 'too-many-requests':
    case 'auth/too-many-requests':
      return 'Too many attempts. Please try again later.';
    case 'operation-not-allowed':
    case 'auth/operation-not-allowed':
      return 'This sign-in method is not enabled. Please contact support.';
    case 'account-exists-with-different-credential':
    case 'auth/account-exists-with-different-credential':
      return 'An account already exists with this email using a different sign-in method.';
    case 'requires-recent-login':
    case 'auth/requires-recent-login':
      return 'Please sign in again to complete this action.';
    case 'popup-blocked':
    case 'auth/popup-blocked':
      return 'Your browser blocked the Google sign-in popup. Allow popups and try again.';
    case 'unauthorized-domain':
    case 'auth/unauthorized-domain':
      return 'Google sign-in is not allowed on this domain yet.';
    case 'web-context-canceled':
    case 'auth/web-context-canceled':
      return 'Google sign-in was cancelled.';
    default:
      return 'Something went wrong. Please try again.';
  }
}
