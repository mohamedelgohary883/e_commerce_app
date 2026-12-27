import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Settings',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
        ),
        body: ListView(
          children: [
            const ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Account'),
            ),
            const ListTile(
              leading: Icon(Icons.notifications_outlined),
              title: Text('Notifications'),
            ),
            Builder(
              builder: (context) => ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Log out'),
                onTap: () async {
                  await context.read<AuthCubit>().logout();
                  if (context.mounted) context.go('/sign_in_view');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
