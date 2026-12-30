import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/brand_mark.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _redirect());
  }

  Future<void> _redirect() async {
    // small delay so the splash is actually visible instead of flashing
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final localStorage = getIt<LocalStorageService>();

    if (!localStorage.isOnboardingSeen()) {
      context.go('/onboarding');
      return;
    }

    // Verified users land signed in; everyone else browses as a guest.
    await getIt<AuthRepo>().hasVerifiedSession();
    if (!mounted) return;
    AuthSession.instance.refresh();
    context.go('/home_view');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageHorizontal,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BrandMark(iconScale: 2),
                const SizedBox(height: AppSpacing.splashTaglineTopGap),
                Text(
                  'Accessories to make your own.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.muted,
                ),
                const SizedBox(height: AppSpacing.splashLoaderTopGap),
                SizedBox.square(
                  dimension: AppSizes.loadingIndicatorSize,
                  child: CircularProgressIndicator(
                    strokeWidth: AppSizes.loadingIndicatorStrokeWidth,
                    color: AppColors.emerald,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
