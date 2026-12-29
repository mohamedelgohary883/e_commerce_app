import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_google_button.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_or_divider.dart';
import 'package:flutter/material.dart';

/// Divider plus Google button shown below the primary auth action.
class AuthGoogleSection extends StatelessWidget {
  const AuthGoogleSection({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.authDividerTopGap),
        const AuthOrDivider(),
        const SizedBox(height: AppSpacing.authGoogleTopGap),
        AuthGoogleButton(onPressed: onPressed, isLoading: isLoading),
      ],
    );
  }
}
