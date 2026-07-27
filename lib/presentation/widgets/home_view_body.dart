import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/presentation/cubit/category_cubit/category_cubit.dart';
import 'package:e_commerce_app/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().getProducts();
    context.read<CategoryCubit>().getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shop',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 104,
              child: BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
                  if (state is CategorySuccess) {
                    if (state.categories.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      itemCount: state.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        return SizedBox(
                          width: 64,
                          child: Column(
                            children: [
                              ClipRRect(
                                child: CachedNetworkImage(
                                  width: 56,
                                  height: 56,
                                  fit: BoxFit.cover,
                                  imageUrl: category.coverPictureUrl ?? '',
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        color: Colors.grey.shade200,
                                        child: const Icon(
                                          Icons.category_outlined,
                                          size: 24,
                                        ),
                                      ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                category.name ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else if (state is CategoryFailure) {
                    return SizedBox.shrink();
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.only(
              top: 0,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            sliver: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductSuccess) {
                  return SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.68,
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          ProductItem(productModel: state.products[index]),
                      childCount: state.products.length,
                    ),
                  );
                } else if (state is ProductFailure) {
                  return SliverFillRemaining(
                    child: Center(child: Text(state.errorMessage)),
                  );
                } else {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
