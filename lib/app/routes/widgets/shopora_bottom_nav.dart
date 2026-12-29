import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const List<_NavDestination> _destinations = [
  _NavDestination('Home', Icons.home_outlined),
  _NavDestination('Favorites', Icons.favorite_border),
  _NavDestination('Cart', Icons.shopping_bag_outlined),
  _NavDestination('Profile', Icons.person_outline),
];

class _NavDestination {
  const _NavDestination(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Shopora bottom navigation with active mint pill and cart count badge.
class ShoporaBottomNav extends StatelessWidget {
  const ShoporaBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final int cartCount = context.select<CartCubit, int>((cubit) {
      final CartState state = cubit.state;
      return state is CartUpdated ? state.totalCount : 0;
    });

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.bottomNavSurface,
        border: Border(
          top: BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
          child: Row(
            children: [
              for (int index = 0; index < _destinations.length; index++)
                Expanded(
                  child: _NavItem(
                    label: _destinations[index].label,
                    icon: _destinations[index].icon,
                    isActive: currentIndex == index,
                    badgeCount: _destinations[index].label == 'Cart'
                        ? cartCount
                        : 0,
                    onTap: () => onTap(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final Color foreground = isActive ? AppColors.pine : AppColors.muted;
    final String semanticLabel = label == 'Cart' && badgeCount > 0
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
                        if (badgeCount > 0)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: _CartBadge(count: badgeCount),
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

class _CartBadge extends StatelessWidget {
  const _CartBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final String text = count > 99 ? '99+' : '$count';
    return SizedBox.square(
      dimension: AppSizes.navBadgeSize,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.pine,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: AppTextStyles.fontFamilyBody,
                fontSize: 10,
                height: 1,
                fontWeight: FontWeight.w700,
                color: AppColors.card,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
