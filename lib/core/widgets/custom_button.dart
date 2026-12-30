import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    this.isLoading = false,
    required this.text,
    this.trailingIcon,
  });

  final void Function()? onPressed;
  final bool isLoading;
  final String text;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final Color foregroundColor = onPressed == null
        ? AppColors.muted
        : AppColors.onAccent;

    final Widget child;
    if (isLoading) {
      child = SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: foregroundColor,
        ),
      );
    } else if (trailingIcon == null) {
      child = Text(text);
    } else {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text),
          const SizedBox(width: AppSpacing.buttonTrailingIconGap),
          Icon(trailingIcon, color: foregroundColor),
        ],
      );
    }

    return ElevatedButton(onPressed: onPressed, child: child);
  }
}
