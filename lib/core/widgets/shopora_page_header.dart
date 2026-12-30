import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Shared pushed-screen header: circular back control + Playfair title.
class ShoporaPageHeader extends StatelessWidget {
  const ShoporaPageHeader({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.line,
              width: AppSizes.borderWidth,
            ),
          ),
          child: IconButton(
            onPressed: onBack,
            tooltip: 'Back',
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: AppColors.ink,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(
              width: AppSizes.authBackButtonSize,
              height: AppSizes.authBackButtonSize,
            ),
            style: IconButton.styleFrom(
              shape: const CircleBorder(),
              fixedSize: const Size.square(AppSizes.authBackButtonSize),
              minimumSize: const Size.square(AppSizes.authBackButtonSize),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.authHeaderGap),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.screenHeading,
          ),
        ),
        ?trailing,
      ],
    );
  }
}
