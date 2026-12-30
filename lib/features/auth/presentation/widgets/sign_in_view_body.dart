import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/password_policy.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_google_section.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_link_button.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_notice.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({
    super.key,
    required this.formKey,
    required this.emailFieldKey,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.isPrimaryLoading,
    required this.isGoogleLoading,
    this.errorMessage,
    this.successMessage,
    this.showResendVerification = false,
    this.returnToLocation,
  });

  final GlobalKey<FormState> formKey;
  final GlobalKey<FormFieldState<String>> emailFieldKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final bool isPrimaryLoading;
  final bool isGoogleLoading;
  final String? errorMessage;
  final String? successMessage;
  final bool showResendVerification;
  final String? returnToLocation;

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final String? from = returnToLocation;
    final String signUpLocation = (from == null || from.isEmpty)
        ? '/'
        : '/?from=${Uri.encodeQueryComponent(from)}';
    return AuthPageShell(
      heading: 'Welcome back',
      onBack: () =>
          context.canPop() ? context.pop() : context.go('/onboarding'),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextFormField(
              controller: emailController,
              fieldKey: emailFieldKey,
              keyboardType: TextInputType.emailAddress,
              label: 'Email address',
              text: 'you@example.com',
              validator: (value) => (value == null || !value.contains('@'))
                  ? 'Please enter a valid email'
                  : null,
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            CustomTextFormField(
              isPassword: true,
              controller: passwordController,
              label: 'Password',
              text: PasswordPolicy.signInHint,
              validator: PasswordPolicy.validateForSignIn,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: AuthLinkButton(
                label: 'Forgot password?',
                onPressed: isLoading
                    ? null
                    : () {
                        final isValid =
                            emailFieldKey.currentState?.validate() ?? false;
                        if (isValid) {
                          authCubit.sendPasswordResetEmail(
                            email: emailController.text,
                          );
                        }
                      },
              ),
            ),
            _StatusMessage(
              errorMessage: errorMessage,
              successMessage: successMessage,
              showResendVerification: showResendVerification,
              isLoading: isLoading,
              onResend: authCubit.resendVerificationEmail,
            ),
            CustomButton(
              isLoading: isPrimaryLoading,
              onPressed: isLoading
                  ? null
                  : () {
                      if (formKey.currentState!.validate()) {
                        authCubit.login(
                          email: emailController.text.trim(),
                          password: passwordController.text,
                        );
                      }
                    },
              text: 'Sign in',
              trailingIcon: Icons.arrow_forward,
            ),
            AuthGoogleSection(
              isLoading: isGoogleLoading,
              onPressed: isLoading ? null : () => authCubit.signInWithGoogle(),
            ),
            const SizedBox(height: AppSpacing.authFooterTopGap),
            AuthFooter(
              prompt: 'New to Shopora?',
              actionLabel: 'Sign up',
              onPressed: () => context.push(signUpLocation),
            ),
            const SizedBox(height: 2),
            AuthLinkButton(
              label: 'Continue as guest',
              color: AppColors.muted,
              onPressed: () => context.go('/home_view'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  const _StatusMessage({
    required this.errorMessage,
    required this.successMessage,
    required this.showResendVerification,
    required this.isLoading,
    required this.onResend,
  });

  final String? errorMessage;
  final String? successMessage;
  final bool showResendVerification;
  final bool isLoading;
  final Future<void> Function() onResend;

  @override
  Widget build(BuildContext context) {
    if (errorMessage == null && successMessage == null) {
      return const SizedBox(height: AppSpacing.authSubmitTopGap);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (errorMessage != null)
          Text(
            errorMessage!,
            style: AppTextStyles.body.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          )
        else
          AuthNotice(message: successMessage!),
        if (showResendVerification)
          AuthLinkButton(
            label: 'Resend verification email',
            onPressed: isLoading ? null : () => onResend(),
            color: AppColors.emeraldText,
            underline: true,
          ),
        const SizedBox(height: AppSpacing.authErrorGap),
      ],
    );
  }
}
