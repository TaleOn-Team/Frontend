import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Auth/presentation/widgets/LogIn_Body.dart';
import 'package:hykaity/core/Utils/exports.dart';
import 'package:flutter/material.dart';
class LoginView extends StatelessWidget {
  const LoginView({super.key});
  static const routeName = 'login';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          showBar(context, "تم تسجيل الدخول بنجاح ", SnackBarType.success);

          //! Navigate to home screen after successful login
        } else if (state is AuthError) {
          showBar(context, state.message, SnackBarType.error);
        }
      },
      builder: (context, state) {
        return const Scaffold(
          body: SafeArea(child: LoginBody()),
        );
      },
    );
  }
}
