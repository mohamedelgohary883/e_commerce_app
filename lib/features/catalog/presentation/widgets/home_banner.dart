import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_banner_art.dart';
import 'package:flutter/material.dart';

class HomeBanner extends StatefulWidget {
  const HomeBanner({super.key, required this.onExplore});

  final VoidCallback onExplore;

  static const String _imageAsset = 'assets/images/welcome_accessories.jpg';

  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOut,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (reduceMotion(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: ClipRRect(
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
                  AppSizes.bannerImageWidthFactor *
                      AppSizes.bannerImageFadeStop;

              return Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(color: AppColors.bannerBackground),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: imageWidth,
                      child: Image.asset(
                        HomeBanner._imageAsset,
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
                        BannerExploreLink(onTap: widget.onExplore),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
