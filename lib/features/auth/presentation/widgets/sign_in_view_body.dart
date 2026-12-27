import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({
    super.key,
    required this._formKey,
    required this._emailController,
    required this._passwordController,
    required this.isLoading,
    this.errorMessage,
  });

  final GlobalKey<FormState> _formKey;
  final TextEditingController _emailController;
  final TextEditingController _passwordController;
  final bool isLoading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return AuthPageShell(
      heading: 'Welcome back',
      onBack: () => context.go('/onboarding'),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextFormField(
              controller: _emailController,
              label: 'Email address',
              text: 'you@example.com',
              validator: (value) => (value == null || !value.contains('@'))
                  ? 'Please enter a valid email'
                  : null,
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            CustomTextFormField(
              isPassword: true,
              controller: _passwordController,
              label: 'Password',
              text: 'At least 6 characters',
              validator: (value) => (value == null || value.length < 6)
                  ? 'Password must be at least 6 characters'
                  : null,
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
              isLoading: isLoading,
              onPressed: isLoading
                  ? null
                  : () {
                      if (_formKey.currentState!.validate()) {
                        context.read<AuthCubit>().login(
                          email: _emailController.text.trim(),
                          password: _passwordController.text,
                        );
                      }
                    },
              text: 'Sign in',
              trailingIcon: Icons.arrow_forward,
            ),
            const SizedBox(height: AppSpacing.authFooterTopGap),
            AuthFooter(
              prompt: 'New to Shopora?',
              actionLabel: 'Sign up',
              onPressed: () => context.push('/'),
            ),
          ],
        ),
      ),
    );
  }
}
