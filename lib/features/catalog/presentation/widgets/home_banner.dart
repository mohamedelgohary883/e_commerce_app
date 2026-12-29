import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key, required this.onExplore});

  final VoidCallback onExplore;

  static const String _imageAsset = 'assets/images/welcome_accessories.jpg';

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: SizedBox(
        height: AppSizes.bannerHeight,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double imageWidth =
                constraints.maxWidth * AppSizes.bannerImageWidthFactor;
            final double imageStart = 1 - AppSizes.bannerImageWidthFactor;
            final double fadeEnd =
                imageStart +
                AppSizes.bannerImageWidthFactor * AppSizes.bannerImageFadeStop;

            return Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: AppColors.bannerBackground),
                Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: imageWidth,
                    child: Image.asset(
                      _imageAsset,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.bannerBackground,
                        AppColors.bannerBackground,
                        AppColors.bannerBackground.withValues(alpha: 0),
                      ],
                      stops: [0, imageStart, fadeEnd],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.homeBannerPadding,
                    AppSpacing.homeBannerPadding,
                    imageWidth,
                    AppSpacing.homeBannerBottomPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'THE STYLE JOURNAL',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bannerEyebrow,
                      ),
                      const SizedBox(height: AppSpacing.homeBannerEyebrowGap),
                      Text(
                        'The Everyday\nEdit',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bannerTitle,
                      ),
                      _ExploreLink(onTap: onExplore),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ExploreLink extends StatelessWidget {
  const _ExploreLink({required this.onTap});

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
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.bannerText,
                      width: AppSizes.borderWidth,
                    ),
                  ),
                ),
                child: const Text(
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
