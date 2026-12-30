import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/domain/entities/auth_user.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_gate.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/profile/presentation/widgets/profile_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Profile tab route (keeps the existing `/settings_view` path).
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  AuthUser? _currentUser() {
    if (!AuthSession.instance.isSignedIn) return null;
    if (!getIt.isRegistered<AuthRepo>()) return null;
    return getIt<AuthRepo>().currentUser;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>(
      create: (context) => getIt<AuthCubit>(),
      child: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, notificationsState) {
          return ValueListenableBuilder<bool>(
            valueListenable: AuthSession.instance.signedIn,
            builder: (context, _, _) {
              final AuthUser? user = _currentUser();
              return ProfileViewBody(
                isSignedIn: user != null,
                displayName: user?.displayName,
                email: user?.email,
                photoUrl: user?.photoUrl,
                hasUnreadNotifications: notificationsState.hasUnread,
                onSignIn: () => openSignIn(context),
                onOrders: () async {
                  final bool allowed = await requireSignIn(
                    context,
                    message: 'Sign in to view your orders.',
                  );
                  if (allowed && context.mounted) await context.push('/orders');
                },
                onNotifications: () => context.push('/notifications'),
                onSignOut: () async {
                  await context.read<AuthCubit>().logout();
                  if (context.mounted) context.go('/home_view');
                },
              );
            },
          );
        },
      ),
    );
  }
}
