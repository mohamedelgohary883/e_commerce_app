import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Design-styled sign-out confirmation; resolves true when confirmed.
Future<bool?> showSignOutDialog(BuildContext context) {
  const TextStyle actionStyle = TextStyle(
    fontFamily: AppTextStyles.fontFamilyBody,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.card,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        side: const BorderSide(
          color: AppColors.line,
          width: AppSizes.borderWidth,
        ),
      ),
      titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      title: Text('Sign out?', style: AppTextStyles.sectionHeading),
      content: Text(
        'You will need to sign in again to access your cart and profile.',
        style: AppTextStyles.muted.copyWith(height: 1.5),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.pine,
            textStyle: actionStyle,
          ),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.error,
            textStyle: actionStyle,
          ),
          child: const Text('Sign out'),
        ),
      ],
    ),
  );
}
