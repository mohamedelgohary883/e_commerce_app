import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/category_repo.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/category_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/product_data_source.dart';
import 'package:e_commerce_app/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:e_commerce_app/features/catalog/data/repositories/category_repo_impl.dart';
import 'package:e_commerce_app/features/catalog/data/repositories/product_repo_impl.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/category_cubit/category_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_details_cubit/product_details_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

const String baseUrl = 'https://accessories-eshop.runasp.net/api';

Future<void> init() async {
  // Local storage
  final sharedPrefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPrefs);
  getIt.registerSingleton<LocalStorageService>(
    LocalStorageServiceImpl(getIt()),
  );

  // Network
  final dio = Dio();

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = getIt<LocalStorageService>().getToken();
        print('REQUEST to ${options.path} | token: $token');

        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        handler.next(options);
      },
    ),
  );

  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<ApiService>(ApiService(getIt(), baseUrl));

  // Products
  getIt.registerSingleton<ProductDataSource>(ProductDataSourceImpl(getIt()));
  getIt.registerSingleton<ProductRepo>(ProductRepoImpl(getIt()));
  getIt.registerSingleton<ProductCubit>(ProductCubit(getIt()));
  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt<ProductRepo>(), getIt<ProductCubit>()),
  );

  // Categories
  getIt.registerSingleton<CategoryDataSource>(CategoryDataSourceImpl(getIt()));
  getIt.registerSingleton<CategoryRepo>(CategoryRepoImpl(getIt()));
  getIt.registerSingleton<CategoryCubit>(CategoryCubit(getIt()));

  // Auth
  getIt.registerSingleton<AuthDataSource>(AuthDataSourceImpl(getIt()));
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(getIt()));
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepo>(), getIt<LocalStorageService>()),
  );
  // Cart
  getIt.registerSingleton<CartCubit>(CartCubit());
}
