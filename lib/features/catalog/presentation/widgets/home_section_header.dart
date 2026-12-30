import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({super.key, this.countLabel, this.onSort});

  final String? countLabel;
  final VoidCallback? onSort;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            'Discover your staples',
            style: AppTextStyles.sectionHeading,
          ),
        ),
        if (countLabel != null) ...[
          const SizedBox(width: 8),
          Text(countLabel!, style: AppTextStyles.sectionCount),
        ],
        if (onSort != null) ...[
          const SizedBox(width: 4),
          _SortButton(onPressed: onSort!),
        ],
      ],
    );
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.pine,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        minimumSize: const Size(0, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontFamily: AppTextStyles.fontFamilyBody,
          fontSize: 13,
          height: 1.2,
          fontWeight: FontWeight.w600,
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.swap_vert_rounded, size: 18),
          SizedBox(width: 4),
          Text('Sort'),
        ],
      ),
    );
  }
}
