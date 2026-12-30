import 'package:e_commerce_app/features/auth/presentation/password_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PasswordPolicy', () {
    test('hints reference the same minimum length as validation', () {
      expect(PasswordPolicy.minLength, 8);
      expect(PasswordPolicy.signInHint, contains('8'));
      expect(PasswordPolicy.signUpHint, contains('8'));
    });

    test('sign-in requires a non-empty password of at least 8 characters', () {
      expect(PasswordPolicy.validateForSignIn(null), 'Password is required');
      expect(
        PasswordPolicy.validateForSignIn('abcdefg'),
        'Password must be at least 8 characters',
      );
      expect(PasswordPolicy.validateForSignIn('abcdefgh'), isNull);
    });

    test('sign-up rejects passwords shorter than 8 characters', () {
      expect(PasswordPolicy.validateForSignUp(''), 'Password is required');
      expect(
        PasswordPolicy.validateForSignUp('Abc!123'),
        'Password must be at least 8 characters',
      );
    });

    test('sign-up requires uppercase, lowercase, and a special character', () {
      expect(
        PasswordPolicy.validateForSignUp('abcdefg!'),
        'Password must contain an uppercase letter',
      );
      expect(
        PasswordPolicy.validateForSignUp('ABCDEFG!'),
        'Password must contain a lowercase letter',
      );
      expect(
        PasswordPolicy.validateForSignUp('Abcdefgh'),
        'Password must contain a special character',
      );
    });

    test('sign-up accepts a password meeting every rule', () {
      expect(PasswordPolicy.validateForSignUp('Secret1!'), isNull);
    });
  });
}
