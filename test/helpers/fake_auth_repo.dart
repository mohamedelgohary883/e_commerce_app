import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class FakeAuthRepo implements AuthRepo {
  FakeAuthRepo({
    this.displayName = 'Alex',
    this.email = 'alex@example.com',
    this.photoUrl,
    this.signedIn = true,
  });

  final String? displayName;
  final String? email;
  final String? photoUrl;
  bool signedIn;

  @override
  bool get isSignedIn => signedIn;

  @override
  AuthUser? get currentUser => signedIn
      ? AuthUser(
          uid: 'test-uid',
          email: email,
          displayName: displayName,
          emailVerified: true,
          photoUrl: photoUrl,
        )
      : null;

  @override
  String? get currentUserDisplayName => signedIn ? displayName : null;

  @override
  Future<bool> hasVerifiedSession() async => signedIn;

  @override
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  }) async {
    signedIn = true;
    return Right(currentUser!);
  }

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
  Future<void> logout() async {
    signedIn = false;
  }
}
