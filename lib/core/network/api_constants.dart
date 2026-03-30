class ApiConstants {
  static const String baseUrl = 'https://createrai-server-proud.onrender.com';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Endpoints
  static const String login = '/auth/login';
  static const String signup = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String getMe = '/auth/me';
}
