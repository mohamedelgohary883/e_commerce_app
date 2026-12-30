import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_gate.dart';
import 'package:flutter/material.dart';

/// Mint "+" add-to-cart control with sign-in gating and a small scale bounce.
class ProductAddButton extends StatefulWidget {
  const ProductAddButton({
    super.key,
    required this.productName,
    required this.onAdd,
  });

  final String productName;
  final VoidCallback onAdd;

  @override
  State<ProductAddButton> createState() => _ProductAddButtonState();
}

class _ProductAddButtonState extends State<ProductAddButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1,
        end: 0.86,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 0.86,
        end: 1.05,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 35,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1.05,
        end: 1,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 25,
    ),
  ]).animate(_controller);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (!isSignedIn()) {
      await requireSignIn(
        context,
        message: 'Sign in to add pieces to your cart.',
      );
      return;
    }
    widget.onAdd();
    if (!reduceMotion(context)) _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final String trimmed = widget.productName.trim();
    final String semanticLabel = trimmed.isEmpty
        ? 'Add to cart'
        : 'Add $trimmed to cart';

    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _handleTap,
        child: SizedBox.square(
          dimension: AppSizes.iconTouchTarget,
          child: Center(
            child: ScaleTransition(
              scale: _scale,
              child: SizedBox.square(
                dimension: AppSizes.visualChip,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.mint,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppRadii.addButton),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add,
                      size: AppSizes.productAddIconSize,
                      color: AppColors.pine,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
