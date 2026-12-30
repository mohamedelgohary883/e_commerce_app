import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/app/routes/widgets/shopora_cart_badge.dart';
import 'package:flutter/material.dart';

class ShoporaNavDestination {
  const ShoporaNavDestination(this.label, this.icon);

  final String label;
  final IconData icon;
}

class ShoporaNavItem extends StatelessWidget {
  const ShoporaNavItem({
    super.key,
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
    this.showBadge = false,
  });

  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;
  final int badgeCount;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final Color foreground = isActive ? AppColors.pine : AppColors.muted;
    final String semanticLabel = showBadge && badgeCount > 0
        ? 'Cart, $badgeCount in cart'
        : label;

    return Semantics(
      button: true,
      selected: isActive,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.bottomNavItem),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.bottomNavItem),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSizes.bottomNavItemMinHeight,
            ),
            child: ExcludeSemantics(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: AppSizes.bottomNavActivePillWidth,
                    height: AppSizes.bottomNavActivePillHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        if (isActive)
                          Container(
                            width: AppSizes.bottomNavActivePillWidth,
                            height: AppSizes.bottomNavActivePillHeight,
                            decoration: BoxDecoration(
                              color: AppColors.mint,
                              borderRadius: BorderRadius.circular(
                                AppRadii.bottomNavItem,
                              ),
                            ),
                          ),
                        Icon(
                          icon,
                          size: AppSizes.navIconSize,
                          color: foreground,
                        ),
                        if (showBadge)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: ShoporaCartBadge(count: badgeCount),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: isActive
                        ? AppTextStyles.navActive
                        : AppTextStyles.navInactive,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
