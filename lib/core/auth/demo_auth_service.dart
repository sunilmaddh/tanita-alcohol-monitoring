/// Demo authentication service for local validation.
/// 
/// This service provides local-only authentication using demo credentials.
/// It is designed to be replaceable with real authentication later.
class DemoAuthService {
  DemoAuthService._();

  // Demo credentials - centralized storage
  static const String demoUserId = 'officer.demo';
  static const String demoPassword = 'Demo@123';

  /// Validates demo credentials locally.
  /// 
  /// Returns true if credentials match the demo user.
  /// No network call or persistence is performed.
  static bool validateDemoCredentials({
    required String userId,
    required String password,
  }) {
    return userId.trim() == demoUserId && password == demoPassword;
  }

  /// Gets the demo user ID for display.
  static String getDemoUserId() => demoUserId;

  /// Gets the demo password for display.
  static String getDemoPassword() => demoPassword;
}
