import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/favorites/presentation/widgets/favorites_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  late final ProductCubit _productCubit;

  @override
  void initState() {
    super.initState();
    _productCubit = getIt<ProductCubit>();
    _productCubit.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductCubit>.value(
      value: _productCubit,
      child: const FavoritesViewBody(),
    );
  }
}
