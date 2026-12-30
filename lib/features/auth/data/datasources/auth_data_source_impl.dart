import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source.dart';
import 'package:e_commerce_app/features/auth/data/firebase_auth_error_mapper.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthDataSourceImpl implements AuthDataSource {
  AuthDataSourceImpl(this._firebaseAuth, this._googleSignIn);

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  @override
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  }) {
    return _run(() async {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        return const Left(
          AuthServiceFailure('Unable to sign in. Please try again.'),
        );
      }
      if (!user.emailVerified) {
        await _firebaseAuth.signOut();
        return Left(EmailNotVerifiedFailure(email.trim()));
      }
      return Right(_toAuthUser(user));
    });
  }

  @override
  Future<Either<Failure, void>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) {
    return _run(() async {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        return const Left(
          AuthServiceFailure('Unable to create account. Please try again.'),
        );
      }
      try {
        await user.updateDisplayName('$firstName $lastName'.trim());
        await user.sendEmailVerification();
        await _firebaseAuth.signOut();
        return const Right(null);
      } catch (_) {
        await _firebaseAuth.signOut();
        rethrow;
      }
    });
  }

  @override
  Future<Either<Failure, AuthUser>> signInWithGoogle() async {
    try {
      final account = await _googleSignIn.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        return const Left(
          AuthServiceFailure(
            'Google sign-in did not return a token. Please try again.',
          ),
        );
      }
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final user = (await _firebaseAuth.signInWithCredential(credential)).user;
      if (user == null) {
        return const Left(
          AuthServiceFailure(
            'Unable to sign in with Google. Please try again.',
          ),
        );
      }
      return Right(_toAuthUser(user));
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Left(GoogleSignInCanceledFailure());
      }
      return const Left(
        AuthServiceFailure('Google sign-in failed. Please try again.'),
      );
    } on FirebaseAuthException catch (e) {
      return Left(AuthServiceFailure(mapFirebaseAuthError(e)));
    } catch (_) {
      return const Left(
        AuthServiceFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> resendVerificationEmail({
    required String email,
    required String password,
  }) {
    return _run(() async {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        return const Left(
          AuthServiceFailure('Unable to resend the verification email.'),
        );
      }
      if (user.emailVerified) {
        await _firebaseAuth.signOut();
        return const Left(
          AuthServiceFailure('Your email is already verified. Please sign in.'),
        );
      }
      try {
        await user.sendEmailVerification();
        await _firebaseAuth.signOut();
        return const Right(null);
      } catch (_) {
        await _firebaseAuth.signOut();
        rethrow;
      }
    });
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail({
    required String email,
  }) {
    return _run(() async {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      return const Right(null);
    });
  }

  @override
  Future<bool> hasVerifiedSession() async {
    final User? user = _firebaseAuth.currentUser;
    if (user == null) return false;
    try {
      await user.reload();
    } catch (_) {
      // Use the cached session when the refresh cannot reach Firebase.
    }
    return _firebaseAuth.currentUser?.emailVerified ?? false;
  }

  @override
  AuthUser? get currentUser => _firebaseAuth.currentUser == null
      ? null
      : _toAuthUser(_firebaseAuth.currentUser!);

  @override
  String? get currentUserDisplayName => _firebaseAuth.currentUser?.displayName;
  @override
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {
      // Firebase sign-out below must still run if Google sign-out fails.
    }
    await _firebaseAuth.signOut();
  }

  Future<Either<Failure, T>> _run<T>(
    Future<Either<Failure, T>> Function() action,
  ) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      return Left(AuthServiceFailure(mapFirebaseAuthError(e)));
    } catch (_) {
      return Left(
        const AuthServiceFailure('Something went wrong. Please try again.'),
      );
    }
  }

  AuthUser _toAuthUser(User user) => AuthUser(
    uid: user.uid,
    email: user.email,
    displayName: user.displayName,
    emailVerified: user.emailVerified,
    photoUrl: user.photoURL,
  );
}
