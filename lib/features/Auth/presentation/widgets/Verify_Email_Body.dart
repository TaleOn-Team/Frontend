import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Auth/presentation/views/LogIn-View.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Auth_Body.dart';
import 'package:hykaity/features/Auth/presentation/widgets/Custom_Button.dart';
import 'package:hykaity/features/Auth/presentation/widgets/OtpField.dart';
import 'package:hykaity/core/Utils/exports.dart';
import 'package:flutter/material.dart';

class VerifyEmailBody extends StatefulWidget {
  final String userId;
  final String email;

  const VerifyEmailBody({
    super.key,
    required this.userId,
    required this.email,
  });

  @override
  State<VerifyEmailBody> createState() => _VerifyEmailBodyState();
}

class _VerifyEmailBodyState extends State<VerifyEmailBody> {
  final GlobalKey<OtpFieldState> otpKey = GlobalKey<OtpFieldState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is OtpVerified) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/home',
            (route) => false,
          );
        } else if (state is AuthError) {
          showBar(context, state.message, SnackBarType.error);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: AuthBody(
            image: Assets.imagesValidateEmail,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 73),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 13),
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: const Color(0xFFD5C9E1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Icon(Icons.email_outlined,
                        color: kPrimaryColor, size: 24),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 24, bottom: 17),
                    child: Text(
                      'تحقق من بريدك الإلكتروني',
                      style: Styles.w70020.copyWith(
                        color: const Color(0xFF505050),
                      ),
                    ),
                  ),
                  Text(
                    'لقد أرسلنا رمزًا إلى\n ${widget.email}',
                    style:
                        Styles.w40014.copyWith(color: const Color(0xFF505050)),
                    textAlign: TextAlign.center,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    child: OtpField(key: otpKey, keyOtp: otpKey),
                  ),
                  state is AuthLoading
                      ? const CircularProgressIndicator()
                      : CustomButton(
                          text: 'تأكيد',
                          onTap: () {
                            final otpState = otpKey.currentState;
                            if (otpState != null) {
                              final otp = otpState.getOtp();
                              if (otp.length == 6) {
                                context
                                    .read<AuthCubit>()
                                    .verifyOtp(widget.userId, otp);
                                showBar(
                                  context,
                                  'تم التحقق من بريدك الإلكتروني',
                                  SnackBarType.success,
                                );
                                Navigator.pushReplacementNamed(
                                    context, LoginView.routeName);
                              } else {
                                showBar(
                                    context,
                                    'الرجاء إدخال رمز التحقق الكامل (6 أرقام)',
                                    SnackBarType.error);
                              }
                            } else {
                              showBar(context, 'حدث خطأ غير متوقع',
                                  SnackBarType.error);
                            }
                          },
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
