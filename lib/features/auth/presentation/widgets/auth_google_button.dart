import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/google_logo.dart';
import 'package:flutter/material.dart';

/// White 48dp secondary auth action with the Google mark and label.
class AuthGoogleButton extends StatelessWidget {
  const AuthGoogleButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonMinHeight,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.card,
          disabledBackgroundColor: AppColors.card,
          foregroundColor: AppColors.ink,
          disabledForegroundColor: AppColors.ink,
          side: const BorderSide(
            color: AppColors.line,
            width: AppSizes.borderWidth,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.button),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.authGoogleHorizontalPadding,
          ),
          minimumSize: const Size.fromHeight(AppSizes.buttonMinHeight),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const SizedBox.square(
                dimension: AppSizes.loadingIndicatorSize,
                child: CircularProgressIndicator(
                  strokeWidth: AppSizes.loadingIndicatorStrokeWidth,
                  color: AppColors.pine,
                ),
              )
            else
              const GoogleLogo(size: AppSizes.authGoogleIconSize),
            const SizedBox(width: AppSpacing.authGoogleIconGap),
            Text('Continue with Google', style: AppTextStyles.label),
          ],
        ),
      ),
    );
  }
}
