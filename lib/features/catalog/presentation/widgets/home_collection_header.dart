import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_states.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_section_header.dart';
import 'package:flutter/material.dart';

/// Section heading plus optional partial-load notice under it.
class HomeCollectionHeader extends StatelessWidget {
  const HomeCollectionHeader({
    super.key,
    this.countLabel,
    this.onSort,
    this.partialMessage,
  });

  final String? countLabel;
  final VoidCallback? onSort;
  final String? partialMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(countLabel: countLabel, onSort: onSort),
        if (partialMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.homeGridTopGap),
            child: HomePartialNotice(message: partialMessage!),
          ),
      ],
    );
  }
}
