import 'package:e_commerce_app/core/local_storage/local_storage_service.dart';
import 'package:e_commerce_app/domain/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  final LocalStorageService localStorageService;
  AuthCubit(this.authRepo, this.localStorageService) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    final result = await authRepo.login(email: email, password: password);
    await result.fold(
      (failure) async => emit(AuthFailure(failure.errMessage)),
      (response) async {
        final token = response['token'] as String?;
        if (token != null && token.isNotEmpty) {
          await localStorageService.saveToken(token);
        }
        emit(LoginSuccess(response));
      },
    );
  }

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final result = await authRepo.signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (response) => emit(SignupSuccess(response)),
    );
  }

  Future<void> verifyEmail({required String email, required String otp}) async {
    emit(AuthLoading());
    final result = await authRepo.verifyEmail(email: email, otp: otp);
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(VerifyEmailSuccess()),
    );
  }

  Future<void> resendOtp({required String email}) async {
    emit(AuthLoading());
    final result = await authRepo.resendOtp(email: email);
    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(ResendOtpSuccess()),
    );
  }

  Future<void> logout() async {
    await localStorageService.clearToken();
    emit(AuthInitial());
  }
}
