import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  String? _pendingVerificationEmail;
  String? _pendingVerificationPassword;

  AuthCubit(this.authRepo) : super(const AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading(AuthOperation.login));
    _clearPendingVerification();

    final result = await authRepo.login(
      email: email.trim(),
      password: password,
    );
    result.fold(
      (failure) {
        if (failure is EmailNotVerifiedFailure) {
          _pendingVerificationEmail = email.trim();
          _pendingVerificationPassword = password;
          emit(AuthFailure(failure.errMessage, isEmailNotVerified: true));
        } else {
          emit(AuthFailure(failure.errMessage));
        }
      },
      (_) {
        AuthSession.instance.refresh();
        emit(const AuthSignedIn());
      },
    );
  }

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading(AuthOperation.signUp));
    _clearPendingVerification();

    final result = await authRepo.signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(SignupSuccess(email.trim())),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading(AuthOperation.google));
    _clearPendingVerification();

    final result = await authRepo.signInWithGoogle();
    result.fold(
      (failure) {
        if (failure is GoogleSignInCanceledFailure) {
          emit(const AuthInitial());
        } else {
          emit(AuthFailure(failure.errMessage));
        }
      },
      (_) {
        AuthSession.instance.refresh();
        emit(const AuthSignedIn());
      },
    );
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    final normalizedEmail = email.trim();
    emit(const AuthLoading(AuthOperation.passwordReset));

    final result = await authRepo.sendPasswordResetEmail(
      email: normalizedEmail,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(PasswordResetEmailSent(normalizedEmail)),
    );
  }

  Future<void> resendVerificationEmail() async {
    final email = _pendingVerificationEmail;
    final password = _pendingVerificationPassword;
    if (email == null || password == null) {
      emit(
        const AuthFailure(
          'Please sign in again to request a verification email.',
        ),
      );
      return;
    }

    emit(const AuthLoading(AuthOperation.resendVerification));
    final result = await authRepo.resendVerificationEmail(
      email: email,
      password: password,
    );
    result.fold(
      (failure) =>
          emit(AuthFailure(failure.errMessage, isEmailNotVerified: true)),
      (_) => emit(VerificationEmailResent(email)),
    );
  }

  Future<void> logout() async {
    await authRepo.logout();
    AuthSession.instance.refresh();
    _clearPendingVerification();
    emit(const AuthInitial());
  }

  void _clearPendingVerification() {
    _pendingVerificationEmail = null;
    _pendingVerificationPassword = null;
  }
}
