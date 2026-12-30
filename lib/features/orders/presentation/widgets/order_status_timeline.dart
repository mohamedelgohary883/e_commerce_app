import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:flutter/material.dart';

/// Card showing the four local-demo order stages derived from order age.
class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final int activeIndex = status.index;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Column(
        children: [
          for (int i = 0; i < OrderStatus.values.length; i++)
            _TimelineStep(
              label: OrderStatus.values[i].label,
              state: i < activeIndex
                  ? _StepState.completed
                  : i == activeIndex
                  ? _StepState.current
                  : _StepState.upcoming,
              isLast: i == OrderStatus.values.length - 1,
              connectorDone: i < activeIndex,
            ),
        ],
      ),
    );
  }
}

enum _StepState { completed, current, upcoming }

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.label,
    required this.state,
    required this.isLast,
    required this.connectorDone,
  });

  final String label;
  final _StepState state;
  final bool isLast;
  final bool connectorDone;

  @override
  Widget build(BuildContext context) {
    final TextStyle labelStyle = switch (state) {
      _StepState.completed => AppTextStyles.label,
      _StepState.current => AppTextStyles.label.copyWith(color: AppColors.pine),
      _StepState.upcoming => AppTextStyles.secondary,
    };
    final String stateLabel = switch (state) {
      _StepState.completed => 'completed',
      _StepState.current => 'current',
      _StepState.upcoming => 'upcoming',
    };
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: '$label, $stateLabel',
      child: SizedBox(
        height: isLast ? 28 : 44,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 28,
              height: isLast ? 28 : 44,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  if (!isLast)
                    Positioned(
                      top: 26,
                      bottom: 0,
                      child: Container(
                        width: 2,
                        color: connectorDone
                            ? AppColors.emerald
                            : AppColors.line,
                      ),
                    ),
                  _StepNode(state: state),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(label, style: labelStyle),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepNode extends StatelessWidget {
  const _StepNode({required this.state});

  final _StepState state;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      _StepState.completed => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.emerald,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(Icons.check_rounded, size: 16, color: AppColors.onAccent),
      ),
      _StepState.current => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.mint,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pine, width: 1.5),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: AppColors.pine,
            shape: BoxShape.circle,
          ),
        ),
      ),
      _StepState.upcoming => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.card,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.line, width: 1),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.muted.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
        ),
      ),
    };
  }
}
