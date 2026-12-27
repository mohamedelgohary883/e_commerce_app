import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/screens/verify_email_view.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_link_button.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({
    super.key,
    required this._formKey,
    required this.widget,
    required this._codeController,
    required this.isLoading,
    this.errorMessage,
  });

  final GlobalKey<FormState> _formKey;
  final VerifyEmailView widget;
  final TextEditingController _codeController;
  final bool isLoading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return AuthPageShell(
      heading: 'Verify your email',
      onBack: () => context.go('/sign_in_view'),
      subtitle: Text(
        'We sent a verification code to ${widget.email}',
        style: AppTextStyles.muted,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextFormField(
              keyboardType: TextInputType.number,
              controller: _codeController,
              label: 'Verification code',
              text: '',
              validator: (value) => (value == null || value.isEmpty)
                  ? 'Please enter the code'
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
                        context.read<AuthCubit>().verifyEmail(
                          email: widget.email,
                          otp: _codeController.text.trim(),
                        );
                      }
                    },
              text: 'Verify',
              trailingIcon: Icons.arrow_forward,
            ),
            const SizedBox(height: AppSpacing.authFooterTopGap),
            Center(
              child: AuthLinkButton(
                label: 'Resend OTP',
                onPressed: () {
                  context.read<AuthCubit>().resendOtp(email: widget.email);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('OTP has been sent again')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
