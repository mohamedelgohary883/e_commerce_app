import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_gate.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Round heart toggle with sign-in gating and a small scale pop on tap.
class FavoriteToggleButton extends StatefulWidget {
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
  State<FavoriteToggleButton> createState() => _FavoriteToggleButtonState();
}

class _FavoriteToggleButtonState extends State<FavoriteToggleButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1,
        end: 0.85,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 30,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 0.85,
        end: 1.22,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 35,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1.22,
        end: 1,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 35,
    ),
  ]).animate(_controller);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (!isSignedIn()) {
      await requireSignIn(context, message: 'Sign in to save favorites.');
      return;
    }
    context.read<FavoritesCubit>().toggleFavorite(widget.productId);
    if (!reduceMotion(context)) _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final bool isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.isFavorite(widget.productId),
    );
    final String subject = widget.productName.trim().isEmpty
        ? 'this piece'
        : widget.productName.trim();
    final String label = isFavorite
        ? 'Remove $subject from favorites'
        : 'Add $subject to favorites';

    return IconButton(
      onPressed: _handleTap,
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
      icon: ScaleTransition(
        scale: _scale,
        child: Container(
          width: widget.visualSize,
          height: widget.visualSize,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            shape: BoxShape.circle,
            border: widget.border,
          ),
          alignment: Alignment.center,
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            size: widget.iconSize,
            color: isFavorite ? AppColors.pine : AppColors.ink,
          ),
        ),
      ),
    );
  }
}
