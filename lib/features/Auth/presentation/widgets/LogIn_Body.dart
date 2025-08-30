import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Auth/presentation/views/SignUp_View.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Auth_Body.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Auth_Header.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Custom_Button.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Password_Field.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Social_Media_Accounts.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Text_Form_Field.dart';
import 'package:hykaity/core/Utils/exports.dart';
class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthBody(
      image: Assets.imagesLogInImage,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: autoValidateMode,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AuthHeader(),
              SizedBox(height: 19.h),

              /// Email
              CustomTextFormField(
                controller: _emailController,
                hintText: 'البريد الالكتروني',
                textInputType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "من فضلك ادخل البريد الالكتروني";
                  }
                  if (!value.contains("@")) {
                    return "صيغة البريد الالكتروني غير صحيحة";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              PasswordField(
                controller: _passwordController,
                hintText: 'كلمة المرور',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "من فضلك ادخل كلمة المرور";
                  }
                  if (value.length < 6) {
                    return "كلمة المرور يجب ألا تقل عن 6 أحرف";
                  }
                  return null;
                },
              ),
              Padding(
                padding: EdgeInsets.only(right: 30.w, top: 8.h),
                child: Text(
                  'نسيت كلمة المرور؟',
                  style: Styles.w40014.copyWith(
                    color: Colors.black.withValues(alpha: 0.35),
                  ),
                ),
              ),

              SizedBox(height: 16.h),
              const SocialMediaAccounts(),
              SizedBox(height: 24.h),
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return CustomButton(
                    text: 'تسجيل الدخول',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<AuthCubit>().login(
                              _emailController.text,
                              _passwordController.text,
                            );
                      } else {
                        setState(() {
                          autoValidateMode = AutovalidateMode.always;
                        });
                      }
                    },
                  );
                },
              ),
              SizedBox(height: 20.h),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'ليس لديك حساب؟ ',
                        style: Styles.w40012.copyWith(
                          color: Colors.black.withValues(alpha: 0.35),
                        ),
                      ),
                      TextSpan(
                        text: 'إنشاء حساب',
                        style: Styles.w70012.copyWith(color: kSecondaryColor),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(context, SignupView.routeName);
                          },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
