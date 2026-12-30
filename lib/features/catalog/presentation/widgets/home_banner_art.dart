import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// "Explore collection" link with underlined label and hand-drawn arrow.
class BannerExploreLink extends StatelessWidget {
  const BannerExploreLink({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Explore collection',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.homeBannerLinkTopGap,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.bannerText,
                      width: AppSizes.borderWidth,
                    ),
                  ),
                ),
                child: Text(
                  'Explore collection',
                  maxLines: 1,
                  style: AppTextStyles.bannerLink,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.homeBannerArrowGap),
            const Padding(
              padding: EdgeInsets.only(
                bottom: AppSpacing.homeBannerArrowBottomInset,
              ),
              child: CustomPaint(
                size: Size(
                  AppSizes.bannerArrowWidth,
                  AppSizes.bannerArrowHeight,
                ),
                painter: _BannerArrowPainter(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BannerArrowPainter extends CustomPainter {
  const _BannerArrowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double halfStroke = AppSizes.bannerArrowStrokeWidth / 2;
    final double centerY = size.height / 2;
    final double left = halfStroke;
    final double right = size.width - halfStroke;
    final double headLeft = size.width * AppSizes.bannerArrowHeadStartRatio;

    final Paint paint = Paint()
      ..color = AppColors.bannerText
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSizes.bannerArrowStrokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path path = Path()
      ..moveTo(left, centerY)
      ..lineTo(right, centerY)
      ..moveTo(headLeft, halfStroke)
      ..lineTo(right, centerY)
      ..lineTo(headLeft, size.height - halfStroke);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BannerArrowPainter oldDelegate) => false;
}
