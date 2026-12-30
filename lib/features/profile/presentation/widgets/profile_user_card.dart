import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

const String _fallbackName = 'Shopora customer';

/// White bordered profile card with photo/initial avatar or guest person icon.
class ProfileUserCard extends StatelessWidget {
  const ProfileUserCard({
    super.key,
    required this.isSignedIn,
    required this.displayName,
    required this.email,
    required this.photoUrl,
  });

  final bool isSignedIn;
  final String? displayName;
  final String? email;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final String name = isSignedIn ? _resolvedName(displayName) : 'Guest shopper';
    final String subtitle = isSignedIn
        ? (email?.trim() ?? '')
        : 'Sign in to preview your account.';
    final String resolvedPhoto = isSignedIn ? (photoUrl?.trim() ?? '') : '';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.profileCardPadding),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.profile),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          _ProfileAvatar(
            isSignedIn: isSignedIn,
            name: name,
            photoUrl: resolvedPhoto,
          ),
          const SizedBox(width: AppSpacing.profileAvatarGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamilyBody,
                    fontSize: 16,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamilyBody,
                      fontSize: 13.5,
                      height: 1.4,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _resolvedName(String? displayName) {
  final String trimmed = displayName?.trim() ?? '';
  return trimmed.isEmpty ? _fallbackName : trimmed;
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({
    required this.isSignedIn,
    required this.name,
    required this.photoUrl,
  });

  final bool isSignedIn;
  final String name;
  final String photoUrl;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: AppSpacing.profileAvatarSize,
        child: !isSignedIn
            ? const _GuestAvatar()
            : photoUrl.isEmpty
            ? _InitialAvatar(name: name)
            : CachedNetworkImage(
                imageUrl: photoUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => _InitialAvatar(name: name),
                errorWidget: (context, url, error) =>
                    _InitialAvatar(name: name),
              ),
      ),
    );
  }
}

class _GuestAvatar extends StatelessWidget {
  const _GuestAvatar();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.mint,
      child: Icon(
        Icons.person_outline_rounded,
        size: 28,
        color: AppColors.pine,
      ),
    );
  }
}

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final String trimmed = name.trim();
    final String initial = trimmed.isEmpty
        ? 'S'
        : String.fromCharCode(trimmed.runes.first).toUpperCase();
    return ColoredBox(
      color: AppColors.mint,
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamilyDisplay,
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: AppColors.pine,
          ),
        ),
      ),
    );
  }
}
