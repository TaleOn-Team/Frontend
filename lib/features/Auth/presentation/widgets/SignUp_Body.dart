import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Auth/presentation/views/Verify_Email_View.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Auth_Body.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Auth_Header.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Custom_Button.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Password_Field.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Terms_And_Conditions.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Text_Form_Field.dart';
import 'package:hykaity/core/Utils/exports.dart';
import 'package:flutter/material.dart';

class SignupBody extends StatefulWidget {
  const SignupBody({super.key});

  @override
  State<SignupBody> createState() => _SignupBodyState();
}

class _SignupBodyState extends State<SignupBody> {
  late bool isTermsAccepted = false;
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (navContext) {
        return BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              if (state.user.id.isNotEmpty && state.user.email.isNotEmpty) {
                showBar(context, state.message, SnackBarType.success);
                print(
                    'Navigating to VerifyEmailView with userId: ${state.user.id}, email: ${state.user.email}');
                Navigator.push(
                  navContext,
                  MaterialPageRoute(
                    builder: (context) => VerifyEmailView(
                      userId: state.user.id,
                      email: state.user.email,
                    ),
                  ),
                );
              } else {
                print(
                    'Navigation failed: userId or email is empty. userId=${state.user.id}, email=${state.user.email}');
                showBar(
                    context,
                    'Registration succeeded but user data is incomplete',
                    SnackBarType.error);
              }
            } else if (state is AuthError) {
              showBar(context, state.message, SnackBarType.error);
            }
          },
          builder: (context, state) {
            return AuthBody(
              image: Assets.imagesLogInImage,
              child: SingleChildScrollView(
                child: Form(
                  key: key,
                  autovalidateMode: autoValidateMode,
                  child: Column(
                    children: [
                      const AuthHeader(),
                      SizedBox(height: 19.h),
                      CustomTextFormField(
                        hintText: 'الأســـــــم',
                        textInputType: TextInputType.name,
                        prefixIcon: const Icon(Icons.person_outline),
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال الاسم';
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        hintText: 'البريد الالكتروني',
                        textInputType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        controller: emailController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال البريد الإلكتروني';
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value)) {
                            return 'البريد الإلكتروني غير صالح';
                          }
                          return null;
                        },
                      ),
                      PasswordField(
                        hintText: 'كلمة المرور',
                        controller: passwordController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال كلمة المرور';
                          }
                          if (value.length < 6) {
                            return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                          }
                          if (!value.contains(RegExp(r'[A-Z]'))) {
                            return 'كلمة المرور يجب أن تحتوي على حرف كبير واحد على الأقل';
                          }
                          return null;
                        },
                      ),
                      PasswordField(
                        hintText: 'تأكيد كلمة المرور',
                        controller: confirmPasswordController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال تأكيد كلمة المرور';
                          }
                          if (value != passwordController.text) {
                            return 'كلمة المرور غير متطابقة';
                          }
                          return null;
                        },
                      ),
                      TermsAndConditions(onChanged: (bool value) {
                        setState(() {
                          isTermsAccepted = value;
                        });
                      }),
                      Padding(
                        padding: EdgeInsets.only(bottom: 50.h),
                        child: state is AuthLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                                text: 'إنشئ حسابك',
                                onTap: () {
                                  print('Form Submission Attempted');
                                  if (key.currentState!.validate()) {
                                    if (isTermsAccepted) {
                                      final name = nameController.text.trim();
                                      final email = emailController.text.trim();
                                      final password =
                                          passwordController.text.trim();
                                      final confirmPassword =
                                          confirmPasswordController.text.trim();
                                      print(
                                          'Register Attempt: {name: $name, email: $email, password: $password, confirmPassword: $confirmPassword}');
                                      context.read<AuthCubit>().register(
                                            name,
                                            email,
                                            password,
                                            confirmPassword,
                                          );
                                    } else {
                                      showBar(
                                          context,
                                          'يجب الموافقه على الشروط و الاحكام',
                                          SnackBarType.error);
                                    }
                                  } else {
                                    setState(() {
                                      autoValidateMode =
                                          AutovalidateMode.always;
                                    });
                                  }
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
