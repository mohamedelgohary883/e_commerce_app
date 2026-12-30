import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/sign_in_prompt_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Returns true when a signed-in session is active.
bool isSignedIn() => AuthSession.instance.isSignedIn;

/// True when the action can run right now. Guests see the sign-in prompt and
/// may continue to the sign-in screen; the pending action is not replayed.
Future<bool> requireSignIn(
  BuildContext context, {
  required String message,
}) async {
  if (isSignedIn()) return true;
  final bool wantsSignIn = await showSignInPrompt(context, message: message);
  if (wantsSignIn && context.mounted) {
    await openSignIn(context);
  }
  return false;
}

/// Pushes sign-in, preserving the current location for post-sign-in return.
Future<void> openSignIn(BuildContext context) {
  final String? from = _currentLocation(context);
  final bool hasFrom =
      from != null &&
      from.isNotEmpty &&
      !from.startsWith('/sign_in_view') &&
      from != '/splash' &&
      from != '/onboarding';
  final String query = hasFrom ? '?from=${Uri.encodeQueryComponent(from)}' : '';
  return context.push('/sign_in_view$query');
}

String? _currentLocation(BuildContext context) {
  try {
    return GoRouterState.of(context).uri.toString();
  } catch (_) {
    return null;
  }
}
