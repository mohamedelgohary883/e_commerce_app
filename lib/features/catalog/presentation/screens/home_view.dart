import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Shared singleton: never close it when this branch is torn down.
    return BlocProvider<ProductCubit>.value(
      value: getIt<ProductCubit>(),
      child: const HomeViewBody(),
    );
  }
}
