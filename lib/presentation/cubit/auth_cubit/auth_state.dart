part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class LoginSuccess extends AuthState {
  final Map<String, dynamic> response;
  LoginSuccess(this.response);
}

final class SignupSuccess extends AuthState {
  final Map<String, dynamic> response;
  SignupSuccess(this.response);
}

final class VerifyEmailSuccess extends AuthState {}

final class ResendOtpSuccess extends AuthState {}

final class AuthFailure extends AuthState {
  final String errorMessage;
  AuthFailure(this.errorMessage);
}
