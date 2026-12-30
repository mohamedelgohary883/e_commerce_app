import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/app/routes/main_shell.dart';
import 'package:e_commerce_app/features/auth/presentation/screens/sign_in_view.dart';
import 'package:e_commerce_app/features/auth/presentation/screens/sign_up_view.dart';
import 'package:e_commerce_app/features/cart/presentation/screens/cart_view.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_details_cubit/product_details_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/screens/home_view.dart';
import 'package:e_commerce_app/features/catalog/presentation/screens/product_details_view.dart';
import 'package:e_commerce_app/features/favorites/presentation/screens/favorites_view.dart';
import 'package:e_commerce_app/features/onboarding/presentation/screens/on_boarding_view.dart';
import 'package:e_commerce_app/features/onboarding/presentation/screens/splash_view.dart';
import 'package:e_commerce_app/features/profile/presentation/screens/profile_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  /// Factory for the app's navigator graph; the app rebuilds it when the
  /// theme changes so const subtrees pick up the new palette too.
  static GoRouter Function(String initialLocation) buildRouter = _create;

  static GoRouter _create(String initialLocation) => GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashView()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) {
          return const SignUpView();
        },
      ),
      GoRoute(
        path: '/sign_in_view',
        builder: (context, state) {
          final email = state.extra is String ? state.extra as String : null;
          return SignInView(initialEmail: email);
        },
      ),
      GoRoute(
        path: '/product_details_view/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return BlocProvider<ProductDetailsCubit>(
            create: (context) =>
                getIt<ProductDetailsCubit>()..getProductDetails(id),
            child: ProductDetailsView(productId: id),
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainView(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home_view',
                builder: (context, state) => const HomeView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites_view',
                builder: (context, state) => const FavoritesView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart_view',
                builder: (context, state) => const CartView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings_view',
                builder: (context, state) => const ProfileView(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
