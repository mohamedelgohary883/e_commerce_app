import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/network/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthDataSource {
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, Map<String, dynamic>>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> verifyEmail({
    required String email,
    required String otp,
  });

  Future<Either<Failure, Map<String, dynamic>>> resendOtp({
    required String email,
  });
}

class AuthDataSourceImpl implements AuthDataSource {
  final ApiService apiService;
  AuthDataSourceImpl(this.apiService);

  @override
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  }) async {
    try {
      final body = {"email": email, "password": password};
      final response = await apiService.post("/auth/login", data: body);
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final body = {
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'password': password,
      };
      final response = await apiService.post('/auth/register', data: body);
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> verifyEmail({
    required String email,
    required String otp,
  }) async {
    try {
      await apiService.post(
        '/auth/verify-email',
        data: {'email': email, 'otp': otp},
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> resendOtp({
    required String email,
  }) async {
    try {
      final response = await apiService.post(
        '/auth/resend-otp',
        data: {'email': email},
      );
      return Right(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
