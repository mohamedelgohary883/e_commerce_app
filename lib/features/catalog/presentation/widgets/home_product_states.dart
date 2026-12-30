import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:flutter/material.dart';

class HomeLoadingState extends StatelessWidget {
  const HomeLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox.square(
        dimension: AppSizes.loadingIndicatorSize,
        child: CircularProgressIndicator(
          strokeWidth: AppSizes.loadingIndicatorStrokeWidth,
          color: AppColors.emerald,
        ),
      ),
    );
  }
}

class HomeEmptyState extends StatelessWidget {
  const HomeEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const _MessageBlock(
      title: 'No pieces yet',
      message: 'New arrivals are on their way. Check back soon.',
    );
  }
}

class HomeNoResultsState extends StatelessWidget {
  const HomeNoResultsState({super.key, required this.onClearFilters});

  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return ShoporaEmptyState(
      icon: Icons.search_off_rounded,
      title: 'No products found',
      message: 'Try a different search or category.',
      actionLabel: 'Clear filters',
      onAction: onClearFilters,
    );
  }
}

class HomePartialNotice extends StatelessWidget {
  const HomePartialNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: AppColors.error,
          ),
          const SizedBox(width: AppSpacing.homeStateGap),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.muted.copyWith(fontSize: 13, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeErrorState extends StatelessWidget {
  const HomeErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _MessageBlock(
      title: 'Something went wrong',
      message: message,
      action: CustomButton(onPressed: onRetry, text: 'Try again'),
    );
  }
}

class _MessageBlock extends StatelessWidget {
  const _MessageBlock({
    required this.title,
    required this.message,
    this.action,
  });

  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.sectionHeading,
          ),
          const SizedBox(height: AppSpacing.homeStateGap),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.muted,
          ),
          if (action != null) ...[
            const SizedBox(height: AppSpacing.homeStateActionGap),
            action!,
          ],
        ],
      ),
    );
  }
}
