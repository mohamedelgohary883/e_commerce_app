import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/auth/data/firebase_auth_error_mapper.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Signs in with Google: Firebase popup on web, native Google SDK elsewhere.
Future<Either<Failure, AuthUser>> signInWithGoogleService({
  required FirebaseAuth firebaseAuth,
  required GoogleSignIn googleSignIn,
}) {
  if (kIsWeb) return _signInWithPopup(firebaseAuth);
  return _signInNative(firebaseAuth, googleSignIn);
}

Future<Either<Failure, AuthUser>> _signInWithPopup(
  FirebaseAuth firebaseAuth,
) async {
  try {
    final credential = await firebaseAuth.signInWithPopup(GoogleAuthProvider());
    final user = credential.user;
    if (user == null) {
      return const Left(
        AuthServiceFailure('Unable to sign in with Google. Please try again.'),
      );
    }
    return Right(_toAuthUser(user));
  } on FirebaseAuthException catch (e) {
    if (e.code == 'popup-closed-by-user' ||
        e.code == 'cancelled-popup-request') {
      return const Left(GoogleSignInCanceledFailure());
    }
    return Left(AuthServiceFailure(mapFirebaseAuthError(e)));
  } catch (_) {
    return const Left(
      AuthServiceFailure('Google sign-in failed. Please try again.'),
    );
  }
}

Future<Either<Failure, AuthUser>> _signInNative(
  FirebaseAuth firebaseAuth,
  GoogleSignIn googleSignIn,
) async {
  try {
    final account = await googleSignIn.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      return const Left(
        AuthServiceFailure(
          'Google sign-in did not return a token. Please try again.',
        ),
      );
    }
    final credential = GoogleAuthProvider.credential(idToken: idToken);
    final user = (await firebaseAuth.signInWithCredential(credential)).user;
    if (user == null) {
      return const Left(
        AuthServiceFailure('Unable to sign in with Google. Please try again.'),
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

Future<void> signOutGoogleService(GoogleSignIn googleSignIn) async {
  if (kIsWeb) return;
  try {
    await googleSignIn.signOut();
  } catch (_) {
    // Firebase sign-out must still run if Google sign-out fails.
  }
}

AuthUser _toAuthUser(User user) => AuthUser(
  uid: user.uid,
  email: user.email,
  displayName: user.displayName,
  emailVerified: user.emailVerified,
  photoUrl: user.photoURL,
);
