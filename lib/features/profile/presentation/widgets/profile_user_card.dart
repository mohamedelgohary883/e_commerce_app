import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

const String _fallbackName = 'Shopora customer';

/// White bordered profile card with Firebase photo or pine initial avatar.
class ProfileUserCard extends StatelessWidget {
  const ProfileUserCard({
    super.key,
    required this.displayName,
    required this.email,
    required this.photoUrl,
  });

  final String? displayName;
  final String? email;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final String name = _resolvedName(displayName);
    final String resolvedEmail = email?.trim() ?? '';
    final String resolvedPhoto = photoUrl?.trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.profileCardPadding),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          _ProfileAvatar(name: name, photoUrl: resolvedPhoto),
          const SizedBox(width: AppSpacing.profileAvatarGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTextStyles.fontFamilyBody,
                    fontSize: 15,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                if (resolvedEmail.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    resolvedEmail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTextStyles.fontFamilyBody,
                      fontSize: 13,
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
  const _ProfileAvatar({required this.name, required this.photoUrl});

  final String name;
  final String photoUrl;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: AppSpacing.profileAvatarSize,
        child: photoUrl.isEmpty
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
          style: const TextStyle(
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
