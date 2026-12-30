import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/app/routes/app_router.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/core/theme/theme_controller.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ECommerceApp extends StatefulWidget {
  const ECommerceApp({super.key});

  @override
  State<ECommerceApp> createState() => _ECommerceAppState();
}

class _ECommerceAppState extends State<ECommerceApp> {
  late ThemeMode _mode;
  late GoRouter _router;

  @override
  void initState() {
    super.initState();
    _mode = ThemeController.instance.themeMode.value;
    _router = AppRouter.buildRouter('/splash');
    ThemeController.instance.themeMode.addListener(_handleThemeChange);
  }

  @override
  void dispose() {
    ThemeController.instance.themeMode.removeListener(_handleThemeChange);
    super.dispose();
  }

  /// Rebuilds the navigator at the current location so every widget, including
  /// const subtrees, picks up the new palette immediately.
  void _handleThemeChange() {
    final ThemeMode next = ThemeController.instance.themeMode.value;
    if (next == _mode) return;
    final String location = _router.routerDelegate.currentConfiguration.uri
        .toString();
    setState(() {
      _mode = next;
      _router = AppRouter.buildRouter(location.isEmpty ? '/splash' : location);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _mode == ThemeMode.dark;
    final ShoporaPalette palette = isDark
        ? ShoporaPalette.dark
        : ShoporaPalette.light;
    AppColors.activate(palette);
    final SystemUiOverlayStyle overlay = isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<CartCubit>()),
        BlocProvider(create: (context) => getIt<FavoritesCubit>()),
        BlocProvider(create: (context) => getIt<OrdersCubit>()),
        BlocProvider(create: (context) => getIt<NotificationsCubit>()),
      ],
      child: MaterialApp.router(
        key: ValueKey<bool>(isDark),
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(palette),
        builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlay.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: palette.bottomNavSurface,
            systemNavigationBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
          ),
          child: child ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}
