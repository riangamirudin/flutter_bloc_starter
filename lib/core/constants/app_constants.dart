/// Application constants
class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://api.example.com';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String tokenKey = 'token';
  static const String userKey = 'user';

  // Pagination
  static const int defaultPageSize = 20;
}

