import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Favorites tab: honest empty state until favorites logic lands later.
class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ivory,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.pageTopGap,
                AppSpacing.pageHorizontal,
                0,
              ),
              child: Text('Favorites', style: AppTextStyles.screenHeading),
            ),
            Expanded(
              child: ShoporaEmptyState(
                icon: Icons.favorite_border,
                title: 'No favorites yet',
                message: 'Save pieces you love and find them here later.',
                actionLabel: 'Browse products',
                onAction: () => context.go('/home_view'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
