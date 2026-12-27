import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource remoteDataSource;
  AuthRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  }) {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) {
    return remoteDataSource.signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
  }

  @override
  Future<Either<Failure, void>> verifyEmail({
    required String email,
    required String otp,
  }) {
    return remoteDataSource.verifyEmail(email: email, otp: otp);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> resendOtp({
    required String email,
  }) {
    return remoteDataSource.resendOtp(email: email);
  }
}
