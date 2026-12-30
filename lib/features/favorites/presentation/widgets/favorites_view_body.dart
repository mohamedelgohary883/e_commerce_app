import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_gate.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_grid.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_states.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

Widget _emptyFavoritesState(BuildContext context) {
  return ShoporaEmptyState(
    icon: Icons.favorite_border,
    title: 'No favorites yet',
    message: 'Save pieces you love and find them here later.',
    actionLabel: 'Browse products',
    onAction: () => context.go('/home_view'),
  );
}

class FavoritesViewBody extends StatelessWidget {
  const FavoritesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ivory,
      child: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: AuthSession.instance.signedIn,
          builder: (context, _, _) {
            final bool signedIn = isSignedIn();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    AppSpacing.pageTopGap,
                    AppSpacing.pageHorizontal,
                    0,
                  ),
                  child: Text('Favorites', style: AppTextStyles.screenHeading),
                ),
                Expanded(
                  child: !signedIn
                      ? _guestFavoritesState(context)
                      : BlocBuilder<FavoritesCubit, FavoritesState>(
                          builder: (context, favorites) {
                            return favorites.isEmpty
                                ? _emptyFavoritesState(context)
                                : _FavoritesGrid(favorites: favorites);
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget _guestFavoritesState(BuildContext context) {
  return ShoporaEmptyState(
    icon: Icons.favorite_border,
    title: 'Sign in to see favorites',
    message:
        'Favorites are saved on this device. Sign in to save pieces you love.',
    actionLabel: 'Sign In',
    onAction: () => openSignIn(context),
  );
}

class _FavoritesGrid extends StatelessWidget {
  const _FavoritesGrid({required this.favorites});

  final FavoritesState favorites;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductFailure) {
          return HomeErrorState(
            message: state.errorMessage,
            onRetry: () => context.read<ProductCubit>().getProducts(),
          );
        }
        if (state is! ProductSuccess) return const HomeLoadingState();

        final products = [
          for (final product in state.products)
            if (favorites.contains(product.id)) product,
        ];
        if (products.isEmpty) {
          return _emptyFavoritesState(context);
        }
        return CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.pageHeadingGap),
            ),
            HomeProductGrid(products: products),
          ],
        );
      },
    );
  }
}
