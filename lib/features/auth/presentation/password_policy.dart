/// Single source of truth for password hints and validation copy.
///
/// Sign-in accepts any existing account password of [minLength]+ characters,
/// while sign-up additionally requires mixed case and a special character.
abstract final class PasswordPolicy {
  static const int minLength = 8;

  static const String signInHint = 'At least $minLength characters';
  static const String signUpHint = '8+ chars with A-Z, a-z & symbol';

  static String? validateForSignIn(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? validateForSignUp(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain an uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain a lowercase letter';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain a special character';
    }
    return null;
  }
}
