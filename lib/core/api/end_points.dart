
// auth_constants.dart
class AuthConstants {
  static const String baseUrl = 'http://taleon.runasp.net/api/';
  static const String loginEndpoint = 'AuthUser/login';
  static const String registerEndpoint = 'AuthUser/register';
  static const String verifyOtpEndpoint = 'AuthUser/verify-otp';
  static const String authTokenKey = 'auth_token';
  static const int connectTimeout = 10000; // 10 seconds
  static const int receiveTimeout = 10000; // 10 seconds
}