import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:flutter/material.dart';

/// Cart count badge that pops whenever the count changes.
class ShoporaCartBadge extends StatefulWidget {
  const ShoporaCartBadge({super.key, required this.count});

  final int count;

  @override
  State<ShoporaCartBadge> createState() => _ShoporaCartBadgeState();
}

class _ShoporaCartBadgeState extends State<ShoporaCartBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1,
        end: 1.28,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 45,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1.28,
        end: 1,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 55,
    ),
  ]).animate(_controller);
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = reduceMotion(context);
  }

  @override
  void didUpdateWidget(covariant ShoporaCartBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.count != widget.count && widget.count > 0 && !_reduceMotion) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.count <= 0) return const SizedBox.shrink();
    final String text = widget.count > 99 ? '99+' : '${widget.count}';
    final Widget badge = SizedBox.square(
      dimension: AppSizes.navBadgeSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.pineSurface,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamilyBody,
                fontSize: 10,
                height: 1,
                fontWeight: FontWeight.w700,
                color: AppColors.onPine,
              ),
            ),
          ),
        ),
      ),
    );
    if (_reduceMotion) return badge;
    return ScaleTransition(scale: _scale, child: badge);
  }
}
