class AuthResponse {
  final User? user;
  final String? token;
  final String? message;
  final Map<String, List<String>>? errors;

  AuthResponse({this.user, this.token, this.message, this.errors});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
      message: json['message'],
      errors: json['errors'] != null
          ? (json['errors'] as Map<String, dynamic>)
              .map((key, value) => MapEntry(key, List<String>.from(value)))
          : null,
    );
  }
}

class User {
  final String id;
  final String name;
  final String email;
  final bool success;
  final List<String> errorMessages;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.success,
    required this.errorMessages,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? json['userId'] ?? "",
      name: json['name'],
      email: json['email'],
      success: json['success'],
      errorMessages: List<String>.from(json['errorMessages'] ?? []),
    );
  }
}
