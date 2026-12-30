import 'package:e_commerce_app/features/auth/data/firebase_auth_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestAuthException extends FirebaseAuthException {
  _TestAuthException(String code) : super(code: code);
}

const Map<String, String> _expectedMessages = <String, String>{
  'invalid-email': 'Please enter a valid email address.',
  'wrong-password': 'Incorrect password. Please try again.',
  'auth/wrong-password': 'Incorrect password. Please try again.',
  'user-not-found': 'No account found with this email address.',
  'auth/user-not-found': 'No account found with this email address.',
  'email-already-in-use':
      'An account with this email already exists. Please sign in instead.',
  'auth/email-already-in-use':
      'An account with this email already exists. Please sign in instead.',
  'weak-password':
      'Your password is too weak. Please choose a stronger password.',
  'auth/weak-password':
      'Your password is too weak. Please choose a stronger password.',
  'network-request-failed':
      'Network error. Please check your internet connection and try again.',
  'auth/network-request-failed':
      'Network error. Please check your internet connection and try again.',
  'invalid-credential': 'Incorrect email or password. Please try again.',
  'auth/invalid-credential': 'Incorrect email or password. Please try again.',
  'invalid-login-credentials': 'Incorrect email or password. Please try again.',
  'auth/invalid-login-credentials':
      'Incorrect email or password. Please try again.',
  'user-disabled': 'This account has been disabled. Please contact support.',
  'auth/user-disabled':
      'This account has been disabled. Please contact support.',
  'too-many-requests': 'Too many attempts. Please try again later.',
  'auth/too-many-requests': 'Too many attempts. Please try again later.',
  'operation-not-allowed':
      'This sign-in method is not enabled. Please contact support.',
  'auth/operation-not-allowed':
      'This sign-in method is not enabled. Please contact support.',
  'account-exists-with-different-credential':
      'An account already exists with this email using a different sign-in method.',
  'auth/account-exists-with-different-credential':
      'An account already exists with this email using a different sign-in method.',
  'requires-recent-login': 'Please sign in again to complete this action.',
  'auth/requires-recent-login': 'Please sign in again to complete this action.',
};

void main() {
  test('maps known Firebase Auth codes to user-facing messages', () {
    _expectedMessages.forEach((String code, String expectedMessage) {
      expect(
        mapFirebaseAuthError(_TestAuthException(code)),
        expectedMessage,
        reason: code,
      );
    });
  });

  test('falls back to a generic message for unknown codes', () {
    expect(
      mapFirebaseAuthError(_TestAuthException('some-unknown-code')),
      'Something went wrong. Please try again.',
    );
  });
}
