part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;
  final String token;

  AuthSuccess(this.user, this.token);
}

class RegisterSuccess extends AuthState {
  final User user;
  final String message;

  RegisterSuccess(this.user, this.message);
}

class OtpVerified extends AuthState {}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}
