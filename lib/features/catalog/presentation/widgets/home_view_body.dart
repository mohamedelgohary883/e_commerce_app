import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_banner.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_category_chips.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_collection_header.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_header.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_grid.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_states.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_search_bar.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_sort_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final GlobalKey _sectionKey = GlobalKey();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().getProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

  void _clearFilters() {
    FocusScope.of(context).unfocus();
    _searchController.clear();
    context.read<ProductCubit>().clearFilters();
  }

  Future<void> _openSortSheet(ProductSort selected) async {
    FocusScope.of(context).unfocus();
    final ProductSort? picked = await showHomeSortSheet(
      context: context,
      selected: selected,
    );
    if (picked != null && mounted) {
      context.read<ProductCubit>().selectSort(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                    HomeSearchBar(
                      controller: _searchController,
                      onQueryChanged: (query) =>
                          context.read<ProductCubit>().setSearchQuery(query),
                      onSubmitted: (query) =>
                          context.read<ProductCubit>().applySearchNow(query),
                      onCleared: () =>
                          context.read<ProductCubit>().clearSearch(),
                    ),
                    const SizedBox(height: AppSpacing.homeChipsTopGap),
                    BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        final ProductSuccess? success = state is ProductSuccess
                            ? state
                            : null;
                        return HomeCategoryChips(
                          categories: success?.categories ?? const <String>[],
                          selectedCategory: success?.selectedCategory,
                          onSelected: (category) {
                            FocusScope.of(context).unfocus();
                            context.read<ProductCubit>().selectCategory(
                              category,
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.homeBannerTopGap),
                    HomeBanner(onExplore: _scrollToCollection),
                    const SizedBox(height: AppSpacing.homeSectionTopGap),
                    BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        if (state is! ProductSuccess) {
                          return HomeCollectionHeader(key: _sectionKey);
                        }
                        return HomeCollectionHeader(
                          key: _sectionKey,
                          countLabel: _piecesLabel(
                            state.visibleProducts.length,
                          ),
                          onSort: () => _openSortSheet(state.sort),
                          partialMessage: state.partialMessage,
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
                if (state is ProductSuccess &&
                    state.visibleProducts.isNotEmpty) {
                  return HomeProductGrid(products: state.visibleProducts);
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
                      ProductSuccess(:final products)
                          when products.isNotEmpty =>
                        HomeNoResultsState(onClearFilters: _clearFilters),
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
