import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/domain/repo/auth_repo.dart';
import 'package:e_commerce_app/domain/repo/product_repo.dart';
import 'package:e_commerce_app/infrastructure/datasources/auth_data_source.dart';
import 'package:e_commerce_app/infrastructure/datasources/product_data_source.dart';
import 'package:e_commerce_app/infrastructure/repos/auth_repo_impl.dart';
import 'package:e_commerce_app/infrastructure/repos/product_repo_impl.dart';
import 'package:e_commerce_app/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/presentation/cubit/product_deatils_cubit/product_details_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

const String baseUrl = 'https://accessories-eshop.runasp.net/api';

Future<void> init() async {
  getIt.registerSingleton<Dio>(Dio());
  getIt.registerSingleton<ApiService>(ApiService(getIt(), baseUrl));

  getIt.registerSingleton<ProductDataSource>(ProductDataSourceImpl(getIt()));
  getIt.registerSingleton<ProductRepo>(ProductRepoImpl(getIt()));
  getIt.registerSingleton<ProductCubit>(ProductCubit(getIt()));
  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt<ProductRepo>(), getIt<ProductCubit>()),
  );
  getIt.registerSingleton<AuthDataSource>(AuthDataSourceImpl(getIt()));
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(getIt()));
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt()));
}
