import 'package:e_commerce_app/domain/repo/auth_repo.dart';
import 'package:e_commerce_app/infrastructure/datasources/auth_data_source.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource remoteDataSource;
  AuthRepoImpl(this.remoteDataSource);

  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) => remoteDataSource.login(email: email, password: password);

  @override
  Future<Map<String, dynamic>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) => remoteDataSource.signUp(
    firstName: firstName,
    lastName: lastName,
    email: email,
    password: password,
  );

  @override
  Future<void> verifyEmail({required String email, required String otp}) =>
      remoteDataSource.verifyEmail(email: email, otp: otp);

  @override
  Future<Map<String, dynamic>> resendOtp({required String email}) =>
      remoteDataSource.resendOtp(email: email);
}
