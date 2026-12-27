import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// White circular back control: 44x44, 1px line border, ink arrow.
class AuthBackButton extends StatelessWidget {
  const AuthBackButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.card,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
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
    );
  }
}
