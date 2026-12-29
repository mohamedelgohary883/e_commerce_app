import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/product_categories.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_banner.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_category_chips.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_header.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_states.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_search_bar.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_section_header.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final GlobalKey _sectionKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().getProducts();
  }

  void _scrollToCollection() {
    final BuildContext? sectionContext = _sectionKey.currentContext;
    if (sectionContext == null) return;
    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  String _greeting() {
    final String? displayName = getIt<AuthRepo>().currentUserDisplayName
        ?.trim();
    if (displayName == null || displayName.isEmpty) return 'Hello.';
    final String firstName = displayName.split(RegExp(r'\s+')).first;
    return 'Hello, $firstName.';
  }

  String _piecesLabel(int count) => '$count ${count == 1 ? 'piece' : 'pieces'}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageHorizontal,
                  AppSpacing.homeHeaderTopGap,
                  AppSpacing.pageHorizontal,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeHeader(),
                    const SizedBox(height: AppSpacing.homeGreetingTopGap),
                    Text(_greeting(), style: AppTextStyles.homeGreeting),
                    Text(
                      'Considered accessories for every day.',
                      style: AppTextStyles.muted,
                    ),
                    const SizedBox(height: AppSpacing.homeSearchTopGap),
                    const HomeSearchBar(),
                    const SizedBox(height: AppSpacing.homeChipsTopGap),
                    BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        final products = state is ProductSuccess
                            ? state.products
                            : const <ProductModel>[];
                        return HomeCategoryChips(
                          categories: categoryLabelsFor(products),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.homeBannerTopGap),
                    HomeBanner(onExplore: _scrollToCollection),
                    const SizedBox(height: AppSpacing.homeSectionTopGap),
                    BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        final String? countLabel = state is ProductSuccess
                            ? _piecesLabel(state.products.length)
                            : null;
                        return HomeSectionHeader(
                          key: _sectionKey,
                          countLabel: countLabel,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.homeGridTopGap),
            ),
            BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductSuccess && state.products.isNotEmpty) {
                  return _ProductGrid(products: state.products);
                }
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    0,
                    AppSpacing.pageHorizontal,
                    AppSpacing.pageBottom,
                  ),
                  sliver: SliverFillRemaining(
                    hasScrollBody: false,
                    child: switch (state) {
                      ProductFailure(:final errorMessage) => HomeErrorState(
                        message: errorMessage,
                        onRetry: () =>
                            context.read<ProductCubit>().getProducts(),
                      ),
                      ProductSuccess() => const HomeEmptyState(),
                      _ => const HomeLoadingState(),
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        0,
        AppSpacing.pageHorizontal,
        AppSpacing.pageBottom,
      ),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final double cardWidth =
              (constraints.crossAxisExtent - AppSpacing.productGridGap) / 2;
          final double cardHeight =
              AppSizes.borderWidth * 2 +
              (cardWidth - AppSizes.borderWidth * 2) /
                  AppSizes.productImageAspectRatio +
              AppSizes.productCardTextAreaHeight;

          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.productGridGap,
              crossAxisSpacing: AppSpacing.productGridGap,
              mainAxisExtent: cardHeight,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => ProductItem(productModel: products[index]),
              childCount: products.length,
            ),
          );
        },
      ),
    );
  }
}
