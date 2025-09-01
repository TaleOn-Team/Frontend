import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Verify_Email_Body.dart';

class VerifyEmailView extends StatelessWidget {
  final String userId;
  final String email;

  const VerifyEmailView({super.key, required this.userId, required this.email});
  static const routeName = 'verify';

  @override
  Widget build(BuildContext context) {
    print('VerifyEmailView built with userId: $userId, email: $email');
    return BlocProvider.value(
      value: context.read<AuthCubit>(),
      child: Scaffold(
        body: SafeArea(child: VerifyEmailBody(userId: userId, email: email)),
      ),
    );
  }
}