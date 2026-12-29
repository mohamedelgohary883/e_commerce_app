import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/shopora_toast.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_menu_row.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_sign_out_button.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_user_card.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/sign_out_dialog.dart';
import 'package:flutter/material.dart';

/// Profile content: user card, deferred account rows, sign-out control.
class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({
    super.key,
    required this.displayName,
    required this.email,
    required this.photoUrl,
    required this.onSignOut,
  });

  final String? displayName;
  final String? email;
  final String? photoUrl;
  final Future<void> Function() onSignOut;

  Future<void> _confirmSignOut(BuildContext context) async {
    final bool? confirmed = await showSignOutDialog(context);
    if (confirmed == true && context.mounted) {
      await onSignOut();
    }
  }

  void _showComingSoon(BuildContext context) {
    showShoporaToast(context, 'Coming soon');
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
              Text('Profile', style: AppTextStyles.screenHeading),
              const SizedBox(height: AppSpacing.pageHeadingGap),
              ProfileUserCard(
                displayName: displayName,
                email: email,
                photoUrl: photoUrl,
              ),
              const SizedBox(height: AppSpacing.profileSectionGap),
              ProfileMenuRow(
                icon: Icons.shopping_bag_outlined,
                label: 'Orders',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: AppSpacing.profileMenuRowGap),
              ProfileMenuRow(
                icon: Icons.location_on_outlined,
                label: 'Addresses',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: AppSpacing.profileMenuRowGap),
              ProfileMenuRow(
                icon: Icons.notifications_none_outlined,
                label: 'Notifications',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: AppSpacing.signOutTopGap),
              ProfileSignOutButton(onPressed: () => _confirmSignOut(context)),
            ],
          ),
        ),
      ),
    );
  }
}
