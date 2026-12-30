import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_view_body.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Profile tab route (keeps the existing `/settings_view` path).
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    return BlocProvider<AuthCubit>(
      create: (context) => getIt<AuthCubit>(),
      child: Builder(
        builder: (context) => ProfileViewBody(
          isSignedIn: user != null,
          displayName: user?.displayName,
          email: user?.email,
          photoUrl: user?.photoURL,
          onSignIn: () => context.push('/sign_in_view'),
          onSignOut: () async {
            await context.read<AuthCubit>().logout();
            if (context.mounted) context.go('/sign_in_view');
          },
        ),
      ),
    );
  }
}
