import 'package:e_commerce_app/core/local_storage/local_storage_service.dart';
import 'package:e_commerce_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _redirect());
  }

  Future<void> _redirect() async {
    // small delay so the splash is actually visible instead of flashing
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final localStorage = getIt<LocalStorageService>();

    if (!localStorage.isOnboardingSeen()) {
      context.go('/onboarding');
      return;
    }

    final token = localStorage.getToken();
    if (token != null && token.isNotEmpty) {
      context.go('/home_view');
    } else {
      context.go('/sign_in_view');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 96),
            SizedBox(height: 24),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
