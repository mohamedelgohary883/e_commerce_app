import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_link_button.dart';
import 'package:flutter/material.dart';

/// Centered muted prompt with an emerald underlined action link.
class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    required this.prompt,
    required this.actionLabel,
    required this.onPressed,
  });

  final String prompt;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.start,
      spacing: AppSpacing.authFooterGap,
      children: [
        Text(prompt, style: AppTextStyles.muted),
        AuthLinkButton(
          label: actionLabel,
          onPressed: onPressed,
          color: AppColors.emeraldText,
          underline: true,
          alignment: Alignment.topCenter,
        ),
      ],
    );
  }
}
