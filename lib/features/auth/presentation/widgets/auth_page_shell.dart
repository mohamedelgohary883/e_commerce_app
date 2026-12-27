import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/brand_mark.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/auth_back_button.dart';
import 'package:flutter/material.dart';

/// Shared Shopora auth frame: header row, brand mark, then page content.
class AuthPageShell extends StatelessWidget {
  const AuthPageShell({
    super.key,
    required this.heading,
    required this.onBack,
    this.subtitle,
    required this.child,
  });

  final String heading;
  final VoidCallback onBack;
  final Widget? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            0,
            AppSpacing.pageHorizontal,
            AppSpacing.pageBottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.authHeaderTopGap),
              Row(
                children: [
                  AuthBackButton(onPressed: onBack),
                  const SizedBox(width: AppSpacing.authHeaderGap),
                  Expanded(
                    child: Text(heading, style: AppTextStyles.screenHeading),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.authBrandTopGap),
              const Align(alignment: Alignment.centerLeft, child: BrandMark()),
              const SizedBox(height: AppSpacing.authBrandBottomGap),
              if (subtitle != null) ...[
                subtitle!,
                const SizedBox(height: AppSpacing.authSubtitleBottomGap),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}
