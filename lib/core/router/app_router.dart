import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../auth/demo_session_service.dart';
import '../../features/auth/presentation/views/forgot_password_screen.dart';
import '../../features/auth/presentation/views/login_screen.dart';
import '../../features/auth/presentation/views/splash_screen.dart';
import '../../features/common/error_scenario_screen.dart';
import '../../features/dashboard/presentation/views/home_dashboard_screen.dart';
import '../../features/device/presentation/views/device_connected_screen.dart';
import '../../features/device/presentation/views/device_connection_progress_screen.dart';
import '../../features/device/presentation/views/device_discovery_screen.dart';
import '../../features/device/presentation/views/device_ready_screen.dart';
import '../../features/device/presentation/views/device_screen.dart';
import '../../features/profile/presentation/views/profile_screen.dart';
import '../../features/settings/presentation/views/settings_screen.dart';
import '../../features/shell/main_navigation_shell.dart';
import '../../features/test/presentation/views/analyze_screen.dart';
import '../../features/test/presentation/views/blow_screen.dart';
import '../../features/test/presentation/views/clean_screen.dart';
import '../../features/test/presentation/views/demo_mode_screen.dart';
import '../../features/test/presentation/views/fine_payment_screen.dart';
import '../../features/test/presentation/views/result_screen.dart';
import '../../features/test/presentation/views/start_screen.dart';
import '../../features/test/presentation/views/test_complete_screen.dart';
import '../../features/test/presentation/views/test_history_screen.dart';
import '../../features/test/presentation/views/test_result_details_screen.dart';
import '../../features/test/presentation/views/wait_screen.dart';
import '../router/app_routes.dart';

class AppRouter {
  AppRouter._();

  static final DemoSessionService _sessionService = DemoSessionService();
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: _sessionService,
    redirect: (context, state) {
      final isAuthenticated = _sessionService.isAuthenticated;
      final location = state.matchedLocation;
      final isAuthRoute =
          location == AppRoutes.login ||
          location == AppRoutes.forgotPassword ||
          location == AppRoutes.splash;

      if (!isAuthenticated && !isAuthRoute) {
        return AppRoutes.login;
      }

      if (isAuthenticated && isAuthRoute) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainNavigationShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (context, state) => const HomeDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.device,
                name: 'device',
                builder: (context, state) => const DeviceScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.testHistory,
                name: 'testHistory',
                builder: (context, state) => const TestHistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.deviceDiscovery,
        name: 'deviceDiscovery',
        builder: (context, state) => const DeviceDiscoveryScreen(),
      ),
      GoRoute(
        path: AppRoutes.deviceConnectionProgress,
        name: 'deviceConnectionProgress',
        builder: (context, state) => const DeviceConnectionProgressScreen(),
      ),
      GoRoute(
        path: AppRoutes.deviceConnected,
        name: 'deviceConnected',
        builder: (context, state) => const DeviceConnectedScreen(),
      ),
      GoRoute(
        path: AppRoutes.deviceReady,
        name: 'deviceReady',
        builder: (context, state) => const DeviceReadyScreen(),
      ),
      GoRoute(
        path: AppRoutes.wait,
        name: 'wait',
        builder: (context, state) => const WaitScreen(),
      ),
      GoRoute(
        path: AppRoutes.start,
        name: 'start',
        builder: (context, state) => const StartScreen(),
      ),
      GoRoute(
        path: AppRoutes.blow,
        name: 'blow',
        builder: (context, state) => const BlowScreen(),
      ),
      GoRoute(
        path: AppRoutes.analyze,
        name: 'analyze',
        builder: (context, state) => const AnalyzeScreen(),
      ),
      GoRoute(
        path: AppRoutes.result,
        name: 'result',
        builder: (context, state) => const ResultScreen(),
      ),
      GoRoute(
        path: AppRoutes.finePayment,
        name: 'finePayment',
        builder: (context, state) => const FinePaymentScreen(),
      ),
      GoRoute(
        path: AppRoutes.clean,
        name: 'clean',
        builder: (context, state) => const CleanScreen(),
      ),
      GoRoute(
        path: AppRoutes.testComplete,
        name: 'testComplete',
        builder: (context, state) => const TestCompleteScreen(),
      ),
      GoRoute(
        path: AppRoutes.testResultDetails,
        name: 'testResultDetails',
        builder: (context, state) => const TestResultDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.testResultDetailsWithId,
        name: 'testResultDetailsWithId',
        builder: (context, state) {
          final testId = state.pathParameters['testId'];
          return TestResultDetailsScreen(testId: testId);
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.demoMode,
        name: 'demoMode',
        builder: (context, state) => const DemoModeScreen(),
      ),
      GoRoute(
        path: AppRoutes.errorScenarioWithKey,
        name: 'errorScenario',
        builder: (context, state) {
          final scenarioKey = state.pathParameters['scenarioKey'];
          return ErrorScenarioScreen(scenarioKey: scenarioKey);
        },
      ),
      GoRoute(
        path: AppRoutes.logout,
        name: 'logout',
        builder: (context, state) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              _sessionService.logout();
              context.go(AppRoutes.login);
            }
          });
          return const SizedBox.shrink();
        },
      ),
    ],
  );
}
