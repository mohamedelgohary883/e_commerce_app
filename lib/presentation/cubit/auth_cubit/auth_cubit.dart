import 'package:e_commerce_app/domain/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  AuthCubit(this.authRepo) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final response = await authRepo.login(email: email, password: password);
      emit(LoginSuccess(response));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final response = await authRepo.signUp(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      emit(SignupSuccess(response));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> verifyEmail({required String email, required String otp}) async {
    emit(AuthLoading());
    try {
      await authRepo.verifyEmail(email: email, otp: otp);
      emit(VerifyEmailSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> resendOtp({required String email}) async {
    emit(AuthLoading());
    try {
      await authRepo.resendOtp(email: email);
      emit(ResendOtpSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
