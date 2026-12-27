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

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({
    super.key,
    required this._formKey,
    required this._firstNameController,
    required this._lastNameController,
    required this._emailController,
    required this._passwordController,
    required this.isLoading,
    this.errorMessage,
  });

  final GlobalKey<FormState> _formKey;
  final TextEditingController _firstNameController;
  final TextEditingController _lastNameController;
  final TextEditingController _emailController;
  final TextEditingController _passwordController;
  final bool isLoading;
  final String? errorMessage;

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  @override
  Widget build(BuildContext context) {
    return AuthPageShell(
      heading: 'Create an account',
      onBack: () => context.go('/sign_in_view'),
      child: Form(
        key: widget._formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CustomTextFormField(
                    controller: widget._firstNameController,
                    label: 'First name',
                    text: 'First name',
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: AppSpacing.formFieldGap),
                Expanded(
                  child: CustomTextFormField(
                    controller: widget._lastNameController,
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
              controller: widget._emailController,
              label: 'Email address',
              text: 'you@example.com',
              validator: (value) => (value == null || !value.contains('@'))
                  ? 'Please enter a valid email'
                  : null,
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            CustomTextFormField(
              isPassword: true,
              controller: widget._passwordController,
              label: 'Password',
              text: 'At least 6 characters',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password is required';
                }

                if (value.length < 8) {
                  return 'Password must be at least 8 characters';
                }

                final hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
                final hasLowercase = RegExp(r'[a-z]').hasMatch(value);
                final hasSpecial = RegExp(
                  r'[!@#$%^&*(),.?":{}|<>]',
                ).hasMatch(value);

                if (!hasUppercase) {
                  return 'Password must contain an uppercase letter';
                }

                if (!hasLowercase) {
                  return 'Password must contain a lowercase letter';
                }

                if (!hasSpecial) {
                  return 'Password must contain a special character';
                }

                return null;
              },
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            if (widget.errorMessage != null) ...[
              Text(
                widget.errorMessage!,
                style: AppTextStyles.body.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(height: AppSpacing.authErrorGap),
            ] else
              const SizedBox(height: AppSpacing.authSubmitTopGap),
            CustomButton(
              isLoading: widget.isLoading,
              onPressed: widget.isLoading
                  ? null
                  : () {
                      if (widget._formKey.currentState!.validate()) {
                        context.read<AuthCubit>().signUp(
                          firstName: widget._firstNameController.text.trim(),
                          lastName: widget._lastNameController.text.trim(),
                          email: widget._emailController.text.trim(),
                          password: widget._passwordController.text,
                        );
                      }
                    },
              text: 'Create account',
              trailingIcon: Icons.arrow_forward,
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
}
