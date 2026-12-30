import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource remoteDataSource;
  AuthRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  }) {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<Either<Failure, void>> signUp({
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
  Future<Either<Failure, AuthUser>> signInWithGoogle() {
    return remoteDataSource.signInWithGoogle();
  }

  @override
  Future<Either<Failure, void>> resendVerificationEmail({
    required String email,
    required String password,
  }) {
    return remoteDataSource.resendVerificationEmail(
      email: email,
      password: password,
    );
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail({
    required String email,
  }) {
    return remoteDataSource.sendPasswordResetEmail(email: email);
  }

  @override
  Future<bool> hasVerifiedSession() {
    return remoteDataSource.hasVerifiedSession();
  }

  @override
  bool get isSignedIn {
    final AuthUser? user = currentUser;
    return user != null && user.emailVerified;
  }

  @override
  AuthUser? get currentUser => remoteDataSource.currentUser;

  @override
  String? get currentUserDisplayName => remoteDataSource.currentUserDisplayName;

  @override
  Future<void> logout() {
    return remoteDataSource.logout();
  }
}
