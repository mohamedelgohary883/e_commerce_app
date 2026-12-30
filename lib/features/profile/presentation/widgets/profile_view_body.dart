import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_menu_card.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_menu_row.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_user_card.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/sign_out_dialog.dart';
import 'package:flutter/material.dart';

/// Profile content: identity card, guest sign-in, menu rows, sign-out flow.
class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({
    super.key,
    required this.isSignedIn,
    required this.displayName,
    required this.email,
    required this.photoUrl,
    required this.onSignIn,
    required this.onOrders,
    required this.onNotifications,
    required this.hasUnreadNotifications,
    required this.onSignOut,
  });

  final bool isSignedIn;
  final String? displayName;
  final String? email;
  final String? photoUrl;
  final VoidCallback onSignIn;
  final VoidCallback onOrders;
  final VoidCallback onNotifications;
  final bool hasUnreadNotifications;
  final Future<void> Function() onSignOut;

  Future<void> _confirmSignOut(BuildContext context) async {
    final bool? confirmed = await showSignOutDialog(context);
    if (confirmed == true && context.mounted) {
      await onSignOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ivory,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.pageTopGap,
            AppSpacing.pageHorizontal,
            AppSpacing.pageBottomGap,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Your profile', style: AppTextStyles.screenHeading),
              const SizedBox(height: AppSpacing.pageHeadingGap),
              ProfileUserCard(
                isSignedIn: isSignedIn,
                displayName: displayName,
                email: email,
                photoUrl: photoUrl,
              ),
              if (!isSignedIn) ...[
                const SizedBox(height: AppSpacing.profileSignInTopGap),
                CustomButton(
                  onPressed: onSignIn,
                  text: 'Sign In',
                  trailingIcon: Icons.arrow_forward,
                ),
              ],
              const SizedBox(height: AppSpacing.profileSectionGap),
              ProfileMenuCard(
                rows: [
                  ProfileMenuRow(
                    icon: Icons.shopping_bag_outlined,
                    label: 'Orders',
                    onTap: onOrders,
                  ),
                  ProfileMenuRow(
                    icon: Icons.notifications_none_outlined,
                    label: 'Notifications',
                    showDot: hasUnreadNotifications,
                    onTap: onNotifications,
                  ),
                  if (isSignedIn)
                    ProfileMenuRow(
                      icon: Icons.logout_rounded,
                      label: 'Log out',
                      onTap: () => _confirmSignOut(context),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
