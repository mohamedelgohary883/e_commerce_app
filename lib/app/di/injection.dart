import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source.dart';
import 'package:e_commerce_app/features/auth/data/datasources/auth_data_source_impl.dart';
import 'package:e_commerce_app/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/core/theme/theme_controller.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/product_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/repositories/product_repo_impl.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_details_cubit/product_details_cubit.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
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
  ThemeController.instance.attachStorage(getIt<LocalStorageService>());

  // Network
  final dio = Dio();
  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<ApiService>(ApiService(getIt(), baseUrl));

  // Products
  getIt.registerSingleton<ProductDataSource>(ProductDataSourceImpl(getIt()));
  getIt.registerSingleton<ProductRepo>(ProductRepoImpl(getIt()));
  getIt.registerSingleton<ProductCubit>(ProductCubit(getIt()));
  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt<ProductRepo>(), getIt<ProductCubit>()),
  );

  // Auth
  getIt.registerSingleton<AuthDataSource>(
    AuthDataSourceImpl(FirebaseAuth.instance, GoogleSignIn.instance),
  );
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(getIt()));
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));
  AuthSession.instance.refresh();

  // Cart, favorites, and local orders
  getIt.registerSingleton<CartCubit>(CartCubit(getIt()));
  getIt.registerSingleton<FavoritesCubit>(FavoritesCubit(getIt()));
  getIt.registerLazySingleton<OrdersCubit>(() => OrdersCubit(getIt()));
  getIt.registerLazySingleton<NotificationsCubit>(
    () => NotificationsCubit(getIt()),
  );
}
