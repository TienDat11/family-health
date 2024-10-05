class ApiEndpoints {
  static const String api = "/";
  // Auth Endpoints
  static const String login = "/auth/login";
  static const String register = "/auth/register";
  static const String refreshToken = "/auth/refresh_token";

  // Feature Endpoints
  static const String banners = "$api/banners";
  static const String services = "$api/services";
  static const String chat = "$api/chat";
  // Profile Endpoints
  static const String profile = "/users/me";
  static String changePassword(String userId) => "/users/$userId/password";
}
