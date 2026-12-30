import 'package:e_commerce_app/app/routes/widgets/shopora_nav_item.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const List<ShoporaNavDestination> _destinations = [
  ShoporaNavDestination('Home', Icons.home_outlined),
  ShoporaNavDestination('Favorites', Icons.favorite_border),
  ShoporaNavDestination('Cart', Icons.shopping_bag_outlined),
  ShoporaNavDestination('Profile', Icons.person_outline),
];

/// Shopora bottom navigation with active mint pill and animated cart badge.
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
      decoration: BoxDecoration(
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
                  child: ShoporaNavItem(
                    label: _destinations[index].label,
                    icon: _destinations[index].icon,
                    isActive: currentIndex == index,
                    showBadge: _destinations[index].label == 'Cart',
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
