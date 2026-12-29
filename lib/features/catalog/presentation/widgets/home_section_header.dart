import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({super.key, this.countLabel});

  final String? countLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            'Discover your staples',
            style: AppTextStyles.sectionHeading,
          ),
        ),
        if (countLabel != null)
          Text(countLabel!, style: AppTextStyles.sectionCount),
      ],
    );
  }
}
