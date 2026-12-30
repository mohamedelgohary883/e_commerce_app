import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/sign_in_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key, this.initialEmail, this.returnToLocation});

  final String? initialEmail;
  final String? returnToLocation;

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _emailFieldKey = GlobalKey<FormFieldState<String>>();
  final _passwordController = TextEditingController();
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _finishSignIn() {
    final String? returnTo = widget.returnToLocation;
    if (context.canPop()) {
      context.pop();
    } else if (returnTo != null &&
        returnTo.isNotEmpty &&
        !returnTo.startsWith('/sign_in_view')) {
      context.go(returnTo);
    } else {
      context.go('/home_view');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSignedIn) {
            _finishSignIn();
          }
        },
        builder: (context, state) {
          final loading = state is AuthLoading ? state : null;
          final failure = state is AuthFailure ? state : null;

          String? successMessage;
          if (state is PasswordResetEmailSent) {
            successMessage =
                'Password reset link sent to ${state.email}. Check your inbox.';
          } else if (state is VerificationEmailResent) {
            successMessage =
                'Verification email sent to ${state.email}. Check your inbox.';
          } else if (state is! AuthFailure && widget.initialEmail != null) {
            successMessage =
                'Verification link sent to ${widget.initialEmail}. '
                'Please verify your email, then sign in.';
          }

          return SignInViewBody(
            formKey: _formKey,
            emailFieldKey: _emailFieldKey,
            emailController: _emailController,
            passwordController: _passwordController,
            isLoading: loading != null,
            isPrimaryLoading: loading?.operation == AuthOperation.login,
            isGoogleLoading: loading?.operation == AuthOperation.google,
            errorMessage: failure?.errorMessage,
            successMessage: successMessage,
            showResendVerification:
                failure?.isEmailNotVerified == true ||
                state is VerificationEmailResent,
            returnToLocation: widget.returnToLocation,
          );
        },
      ),
    );
  }
}
