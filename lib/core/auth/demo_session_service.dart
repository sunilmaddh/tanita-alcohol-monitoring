import 'package:flutter/foundation.dart';

import '../mock/demo_data.dart';

/// Simple session service for local demo authentication state.
///
/// This service tracks whether a user is authenticated.
/// It is designed to be replaced with a real session/auth backend.
class DemoSessionService extends ChangeNotifier {
  static final DemoSessionService _instance = DemoSessionService._internal();

  factory DemoSessionService() {
    return _instance;
  }

  DemoSessionService._internal();

  bool _isAuthenticated = false;
  String? _currentUserId;

  /// Check if user is currently authenticated.
  bool get isAuthenticated => _isAuthenticated;

  /// Get the current authenticated user ID.
  String? get currentUserId => _currentUserId;

  /// Log in a user (demo only).
  void login(String userId) {
    _isAuthenticated = true;
    _currentUserId = userId;
    notifyListeners();
  }

  /// Log out the current user.
  void logout() {
    _isAuthenticated = false;
    _currentUserId = null;
    DemoSettingsState.instance.reset();
    DemoModeState.instance.reset();
    SimulatedDeviceState.instance.reset();
    TestState.reset();
    notifyListeners();
  }
}
