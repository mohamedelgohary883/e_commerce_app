import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/brand_mark.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  void _finish(BuildContext context) {
    if (context.canPop()) {
      // Opened from Profile: return without touching onboarding state/session.
      context.pop();
      return;
    }
    getIt<LocalStorageService>().setOnboardingSeen();
    // Browsing is open to guests; sign-in is only prompted for gated actions.
    context.go('/home_view');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            0,
            AppSpacing.pageHorizontal,
            AppSpacing.pageBottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.welcomeHeaderTopGap),
              const Align(alignment: Alignment.centerLeft, child: BrandMark()),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.welcomeImageTopGap),
                      AspectRatio(
                        aspectRatio: 1.0,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppRadii.welcomeImage,
                          ),
                          child: Image.asset(
                            'assets/images/welcome_accessories.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.welcomeEyebrowTopGap),
                      Text('THE SHOPORA EDIT', style: AppTextStyles.eyebrow),
                      const SizedBox(height: AppSpacing.welcomeHeadingTopGap),
                      Text(
                        'Accessories to make your own.',
                        style: AppTextStyles.welcomeHeading,
                      ),
                      const SizedBox(height: AppSpacing.welcomeSubtitleTopGap),
                      Text(
                        'A considered collection of bags, watches, and finishing touches for every day.',
                        style: AppTextStyles.muted,
                      ),
                      const SizedBox(
                        height: AppSpacing.welcomeSubtitleBottomGap,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  onPressed: () => _finish(context),
                  text: 'Get Started',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
