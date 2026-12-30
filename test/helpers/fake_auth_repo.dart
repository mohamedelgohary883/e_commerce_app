import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class FakeAuthRepo implements AuthRepo {
  FakeAuthRepo({this.displayName = 'Alex'});

  final String? displayName;

  @override
  String? get currentUserDisplayName => displayName;

  @override
  Future<bool> hasVerifiedSession() async => true;

  @override
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, void>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, AuthUser>> signInWithGoogle() async =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, void>> resendVerificationEmail({
    required String email,
    required String password,
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail({
    required String email,
  }) async => throw UnimplementedError();

  @override
  Future<void> logout() async {}
}
