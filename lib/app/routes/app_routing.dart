import 'package:e_commerce_app/injection_container.dart';
import 'package:e_commerce_app/presentation/cubit/product_deatils_cubit/product_details_cubit.dart';
import 'package:e_commerce_app/presentation/screens/cart_view.dart';
import 'package:e_commerce_app/presentation/screens/home_view.dart';
import 'package:e_commerce_app/presentation/screens/main_view.dart';
import 'package:e_commerce_app/presentation/screens/on_boarding_view.dart';
import 'package:e_commerce_app/presentation/screens/product_details_view.dart';
import 'package:e_commerce_app/presentation/screens/setting_view.dart';
import 'package:e_commerce_app/presentation/screens/sign_in_view.dart';
import 'package:e_commerce_app/presentation/screens/sign_up_view.dart';
import 'package:e_commerce_app/presentation/screens/splash_view.dart';
import 'package:e_commerce_app/presentation/screens/verify_email_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter router = GoRouter(
    initialLocation: '/splash',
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
          return const SignInView();
        },
      ),
      GoRoute(
        path: '/verify_email_view',
        builder: (context, state) {
          final email = state.extra as String? ?? '';
          return VerifyEmailView(email: email);
        },
      ),
      GoRoute(
        path: '/product_details_view/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return BlocProvider<ProductDetailsCubit>(
            create: (context) =>
                getIt<ProductDetailsCubit>()..getProductDetails(id),
            child: const ProductDetailsView(),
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
                path: '/cart_view',
                builder: (context, state) => const CartView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings_view',
                builder: (context, state) => const SettingView(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
