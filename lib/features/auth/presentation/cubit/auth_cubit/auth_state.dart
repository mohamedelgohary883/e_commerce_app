part of 'auth_cubit.dart';

enum AuthOperation { login, signUp, google, passwordReset, resendVerification }

sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  final AuthOperation operation;
  const AuthLoading(this.operation);
}

final class AuthSignedIn extends AuthState {
  const AuthSignedIn();
}

final class SignupSuccess extends AuthState {
  final String email;
  const SignupSuccess(this.email);
}

final class PasswordResetEmailSent extends AuthState {
  final String email;
  const PasswordResetEmailSent(this.email);
}

final class VerificationEmailResent extends AuthState {
  final String email;
  const VerificationEmailResent(this.email);
}

final class AuthFailure extends AuthState {
  final String errorMessage;
  final bool isEmailNotVerified;
  const AuthFailure(this.errorMessage, {this.isEmailNotVerified = false});
}
