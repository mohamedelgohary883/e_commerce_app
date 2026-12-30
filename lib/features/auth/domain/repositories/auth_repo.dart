import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthRepo {
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthUser>> signInWithGoogle();

  Future<Either<Failure, void>> resendVerificationEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> sendPasswordResetEmail({required String email});

  Future<bool> hasVerifiedSession();

  bool get isSignedIn;

  AuthUser? get currentUser;

  String? get currentUserDisplayName;

  Future<void> logout();
}
