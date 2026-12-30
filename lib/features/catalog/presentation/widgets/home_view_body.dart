import 'dart:async';

import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_grid.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_product_states.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_top_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final TextEditingController _searchController = TextEditingController();
  bool _gridEntranceDone = false;
  Timer? _gridEntranceTimer;

  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().getProducts();
  }

  @override
  void dispose() {
    _gridEntranceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _scheduleGridEntranceEnd() {
    if (_gridEntranceTimer != null || _gridEntranceDone) return;
    _gridEntranceTimer = Timer(const Duration(milliseconds: 380), () {
      if (!mounted) return;
      setState(() => _gridEntranceDone = true);
    });
  }

  void _clearFilters() {
    FocusScope.of(context).unfocus();
    _searchController.clear();
    context.read<ProductCubit>().clearFilters();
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
            HomeTopSection(searchController: _searchController),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.homeGridTopGap),
            ),
            BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductSuccess &&
                    state.visibleProducts.isNotEmpty) {
                  final bool animate = !_gridEntranceDone;
                  if (animate) _scheduleGridEntranceEnd();
                  return HomeProductGrid(
                    products: state.visibleProducts,
                    animate: animate,
                  );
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
