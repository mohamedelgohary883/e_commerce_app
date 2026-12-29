import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/widgets/sign_up_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is SignupSuccess) {
            context.go('/sign_in_view', extra: state.email);
          } else if (state is AuthSignedIn) {
            context.go('/home_view');
          }
        },
        builder: (context, state) {
          final loading = state is AuthLoading ? state : null;
          return SignUpViewBody(
            formKey: _formKey,
            firstNameController: _firstNameController,
            lastNameController: _lastNameController,
            emailController: _emailController,
            passwordController: _passwordController,
            isLoading: loading != null,
            isPrimaryLoading: loading?.operation == AuthOperation.signUp,
            isGoogleLoading: loading?.operation == AuthOperation.google,
            errorMessage: state is AuthFailure ? state.errorMessage : null,
          );
        },
      ),
    );
  }
}
