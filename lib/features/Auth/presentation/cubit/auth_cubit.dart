import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:hykaity/core/Services/Shared-Prefrence_Singleton.dart';
import 'package:hykaity/core/api/end_points.dart';
import 'package:hykaity/features/Auth/models/auth_models.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Dio dio;

  AuthCubit(this.dio) : super(AuthInitial()) {
    dio.options = BaseOptions(
      baseUrl: AuthConstants.baseUrl,
      contentType: 'application/json',
      responseType: ResponseType.json,
    );
  }

  Future<void> saveToken(String token) async {
    try {
      await Prefs.setString("auth_token", token);
    } catch (e) {
      emit(AuthError("Failed to save token: $e"));
    }
  }

  Future<String?> getToken() async {
    try {
      final token = Prefs.getString("auth_token");
      return token.isNotEmpty ? token : null;
    } catch (e) {
      emit(AuthError("Failed to read token: $e"));
      return null;
    }
  }

  Future<void> logout() async {
    try {
      await Prefs.setString("auth_token", "");
      emit(AuthInitial());
    } catch (e) {
      emit(AuthError("Failed to logout: $e"));
    }
  }

  Future<void> login(String email, String password) async {
    try {
      emit(AuthLoading());
      final response = await dio.post(
        AuthConstants.loginEndpoint,
        data: {'email': email, 'password': password},
      );

      if (response.data is Map<String, dynamic>) {
        final authResponse = AuthResponse.fromJson(response.data);

        if (authResponse.token != null) {
          await saveToken(authResponse.token!);

          emit(AuthSuccess(authResponse.user!, authResponse.token!));
        } else {
          emit(AuthError(authResponse.message ?? 'Email or password is wrong'));
        }
      } else {
        emit(AuthError(response.data.toString()));
      }
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        final errorData = e.response!.data as Map<String, dynamic>;
        emit(AuthError(errorData['message'] ?? 'Login failed'));
      } else {
        emit(AuthError(e.response?.data?.toString() ?? 'Login failed'));
      }
    } catch (e) {
      emit(AuthError("Unexpected error: $e"));
    }
  }

  Future<void> register(String name, String email, String password,
      String confirmPassword) async {
    try {
      emit(AuthLoading());
      final response = await dio.post(
        AuthConstants.registerEndpoint,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'confirmPassword': confirmPassword,
        },
      );
      if (response.data is Map<String, dynamic>) {
        final authResponse = AuthResponse.fromJson(response.data);
        print("Parsed AuthResponse: user=${authResponse.user?.toString()}, "
            "id=${authResponse.user?.id}, email=${authResponse.user?.email}, "
            "success=${authResponse.user?.success}, message=${authResponse.message}");

        if (authResponse.user?.success == true) {
          emit(RegisterSuccess(authResponse.user!, authResponse.message!));
        } else {
          emit(AuthError(authResponse.message ?? 'Registration failed'));
        }
      } else {
        emit(AuthError(response.data.toString()));
      }
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        final errorData = e.response!.data as Map<String, dynamic>;
        String errorMessage = 'Registration failed';

        errorMessage = '';

        if (errorData['message'] != null) {
          errorMessage += errorData['message'].toString();
        }

        if (errorData['errors'] != null) {
          if (errorData['errors'] is List) {
            errorMessage +=
                "\n${(errorData['errors'] as List).map((e) => e.toString()).join("\n")}";
          } else if (errorData['errors'] is Map<String, dynamic>) {
            (errorData['errors'] as Map<String, dynamic>).forEach((key, value) {
              if (value is List) {
                errorMessage +=
                    "\n${value.map((e) => e.toString()).join("\n")}";
              }
            });
          }
        }

        emit(AuthError(errorMessage.trim()));
        emit(AuthError(errorMessage));
      } else {
        emit(AuthError(e.response?.data?.toString() ?? 'Registration failed'));
      }
    } catch (e) {
      emit(AuthError("Unexpected error: $e"));
    }
  }

  Future<void> verifyOtp(String userId, String otpCode) async {
    try {
      emit(AuthLoading());
      final response = await dio.post(
        AuthConstants.verifyOtpEndpoint,
        data: {'userId': userId, 'otpCode': otpCode},
      );
      if (response.data is Map<String, dynamic>) {
        final authResponse = AuthResponse.fromJson(response.data);
        if (response.statusCode == 200 &&
            authResponse.message?.toLowerCase().contains("confirmed") == true) {
          emit(OtpVerified());
        } else {
          emit(AuthError(authResponse.message ?? 'OTP verification failed'));
        }
      } else {
        emit(AuthError(response.data.toString()));
      }
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        final errorData = e.response!.data as Map<String, dynamic>;
        emit(AuthError(errorData['message'] ?? 'Invalid or expired OTP'));
      } else {
        emit(AuthError(
            e.response?.data?.toString() ?? 'Invalid or expired OTP'));
      }
    } catch (e) {
      emit(AuthError("Unexpected error: $e"));
    }
  }
}
