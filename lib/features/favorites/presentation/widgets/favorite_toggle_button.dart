import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Round heart toggle used on product cards and product details.
class FavoriteToggleButton extends StatelessWidget {
  const FavoriteToggleButton({
    super.key,
    required this.productId,
    required this.productName,
    required this.visualSize,
    required this.iconSize,
    required this.backgroundColor,
    this.border,
  });

  final String productId;
  final String productName;
  final double visualSize;
  final double iconSize;
  final Color backgroundColor;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    final bool isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.isFavorite(productId),
    );
    final String label = isFavorite
        ? 'Remove $_subject from favorites'
        : 'Add $_subject to favorites';

    return IconButton(
      onPressed: () => context.read<FavoritesCubit>().toggleFavorite(productId),
      tooltip: label,
      isSelected: isFavorite,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(
        width: AppSizes.iconTouchTarget,
        height: AppSizes.iconTouchTarget,
      ),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(AppSizes.iconTouchTarget),
        minimumSize: const Size.square(AppSizes.iconTouchTarget),
        maximumSize: const Size.square(AppSizes.iconTouchTarget),
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const CircleBorder(),
      ),
      icon: Container(
        width: visualSize,
        height: visualSize,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: border,
        ),
        alignment: Alignment.center,
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: iconSize,
          color: isFavorite ? AppColors.pine : AppColors.ink,
        ),
      ),
    );
  }

  String get _subject {
    final String trimmed = productName.trim();
    return trimmed.isEmpty ? 'this piece' : trimmed;
  }
}
