import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_google_section.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({
    super.key,
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.isPrimaryLoading,
    required this.isGoogleLoading,
    this.errorMessage,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final bool isPrimaryLoading;
  final bool isGoogleLoading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return AuthPageShell(
      heading: 'Create an account',
      onBack: () => context.go('/sign_in_view'),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CustomTextFormField(
                    controller: firstNameController,
                    label: 'First name',
                    text: 'First name',
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: AppSpacing.formFieldGap),
                Expanded(
                  child: CustomTextFormField(
                    controller: lastNameController,
                    label: 'Last name',
                    text: 'Last name',
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            CustomTextFormField(
              controller: emailController,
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
              text: 'At least 6 characters',
              validator: _validatePassword,
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            if (errorMessage != null) ...[
              Text(
                errorMessage!,
                style: AppTextStyles.body.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(height: AppSpacing.authErrorGap),
            ] else
              const SizedBox(height: AppSpacing.authSubmitTopGap),
            CustomButton(
              isLoading: isPrimaryLoading,
              onPressed: isLoading
                  ? null
                  : () {
                      if (formKey.currentState!.validate()) {
                        authCubit.signUp(
                          firstName: firstNameController.text.trim(),
                          lastName: lastNameController.text.trim(),
                          email: emailController.text.trim(),
                          password: passwordController.text,
                        );
                      }
                    },
              text: 'Create account',
              trailingIcon: Icons.arrow_forward,
            ),
            AuthGoogleSection(
              isLoading: isGoogleLoading,
              onPressed: isLoading ? null : () => authCubit.signInWithGoogle(),
            ),
            const SizedBox(height: AppSpacing.authFooterTopGap),
            AuthFooter(
              prompt: 'Already have an account?',
              actionLabel: 'Sign in',
              onPressed: () => context.push('/sign_in_view'),
            ),
          ],
        ),
      ),
    );
  }

  static String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain an uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain a lowercase letter';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain a special character';
    }
    return null;
  }
}
