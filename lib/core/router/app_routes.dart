class AppRoutes {
  AppRoutes._();

  static const splash = '/splash';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const deviceDiscovery = '/device-discovery';
  static const deviceConnectionProgress = '/device-connection-progress';
  static const deviceConnected = '/device-connected';
  static const deviceReady = '/device-ready';
  static const wait = '/wait';
  static const start = '/start';
  static const blow = '/blow';
  static const analyze = '/analyze';
  static const result = '/result';
  static const finePayment = '/fine-payment';
  static const clean = '/clean';
  static const testComplete = '/test-complete';
  static const String testResultDetails = '/test-result-details';
  static const String testResultDetailsWithId = '/test-result-details/:testId';
  static const testHistory = '/test-history';
  static const device = '/device';
  static const profile = '/profile';
  static const settings = '/settings';
  static const demoMode = '/demo-mode';
  static const errorScenario = '/error-scenario';
  static const errorScenarioWithKey = '/error-scenario/:scenarioKey';
  static const logout = '/logout';

  static String testResultDetailsPath(String testId) {
    return '$testResultDetails/$testId';
  }

  static String errorScenarioPath(String scenarioKey) {
    return '$errorScenario/$scenarioKey';
  }
}
