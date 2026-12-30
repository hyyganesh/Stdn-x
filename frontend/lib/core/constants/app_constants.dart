/// Application-wide constants for SDTn-X.
class AppConstants {
  AppConstants._();

  static const String appName = 'SDTn-X';
  static const String fullName = 'Smart Digital Campus';
  static const String tagline = 'Your College. Your Academics. Your Digital World.';
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000/api/v1',
  );
}
