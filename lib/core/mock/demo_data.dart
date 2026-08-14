import 'package:flutter/foundation.dart';

class DemoReading {
  final double value;
  final String status;

  const DemoReading({required this.value, required this.status});
}

class TestResultStatus {
  static const String all = 'All';
  static const String noAlcoholDetected = 'No Alcohol Detected';
  static const String alcoholDetected = 'Alcohol Detected';

  static const List<String> filters = [all, noAlcoholDetected, alcoholDetected];
}

class DemoDevice {
  final String name;
  final String connectionState;
  final bool isConnected;

  const DemoDevice({
    required this.name,
    required this.connectionState,
    required this.isConnected,
  });
}

enum DeviceDemoScenario { normal, sensorError, sensorExpired }

enum DemoErrorScenario {
  deviceNotConnected,
  bluetoothConnectionFailed,
  sensorError,
  blowNotDetected,
  insufficientBreath,
  sensorExpired,
}

enum DemoErrorAction {
  connectDevice,
  retryConnection,
  retrySensor,
  retryBreathSample,
  viewDeviceDetails,
  returnHome,
  cancelConnection,
  cancelTest,
}

enum DemoModeScenario {
  successfulTest,
  alcoholDetected,
  deviceConnectionError,
  sensorError,
  insufficientBreath,
  blowNotDetected,
  sensorExpired,
  deviceDisconnected,
}

enum DemoScenarioDestination {
  home,
  deviceDiscovery,
  deviceReady,
  blow,
  errorScenario,
}

class DemoErrorScenarioConfig {
  final DemoErrorScenario scenario;
  final String scenarioKey;
  final String errorCode;
  final String title;
  final String explanation;
  final String recommendedAction;
  final String primaryButtonLabel;
  final String? secondaryButtonLabel;
  final String retryBehaviour;
  final bool isStartTestPermitted;
  final DemoErrorAction primaryAction;
  final DemoErrorAction? secondaryAction;

  const DemoErrorScenarioConfig({
    required this.scenario,
    required this.scenarioKey,
    required this.errorCode,
    required this.title,
    required this.explanation,
    required this.recommendedAction,
    required this.primaryButtonLabel,
    required this.secondaryButtonLabel,
    required this.retryBehaviour,
    required this.isStartTestPermitted,
    required this.primaryAction,
    required this.secondaryAction,
  });
}

extension DemoErrorScenarioX on DemoErrorScenario {
  String get scenarioKey {
    switch (this) {
      case DemoErrorScenario.deviceNotConnected:
        return 'device-not-connected';
      case DemoErrorScenario.bluetoothConnectionFailed:
        return 'bluetooth-connection-failed';
      case DemoErrorScenario.sensorError:
        return 'sensor-error';
      case DemoErrorScenario.blowNotDetected:
        return 'blow-not-detected';
      case DemoErrorScenario.insufficientBreath:
        return 'insufficient-breath';
      case DemoErrorScenario.sensorExpired:
        return 'sensor-expired';
    }
  }

  static DemoErrorScenario? fromKey(String? key) {
    if (key == null) {
      return null;
    }

    for (final scenario in DemoErrorScenario.values) {
      if (scenario.scenarioKey == key) {
        return scenario;
      }
    }

    return null;
  }
}

extension DemoModeScenarioX on DemoModeScenario {
  String get label {
    switch (this) {
      case DemoModeScenario.successfulTest:
        return 'Successful Test';
      case DemoModeScenario.alcoholDetected:
        return 'Alcohol Detected';
      case DemoModeScenario.deviceConnectionError:
        return 'Device Connection Error';
      case DemoModeScenario.sensorError:
        return 'Sensor Error';
      case DemoModeScenario.insufficientBreath:
        return 'Insufficient Breath';
      case DemoModeScenario.blowNotDetected:
        return 'Blow Not Detected';
      case DemoModeScenario.sensorExpired:
        return 'Sensor Expired';
      case DemoModeScenario.deviceDisconnected:
        return 'Device Disconnected';
    }
  }

  String get description {
    switch (this) {
      case DemoModeScenario.successfulTest:
        return 'Connects the simulated device, configures a 0.00 mg/L result, and opens Device Ready.';
      case DemoModeScenario.alcoholDetected:
        return 'Connects the simulated device, configures a 0.05 mg/L result, and opens Device Ready.';
      case DemoModeScenario.deviceConnectionError:
        return 'Disconnects the device, opens discovery, and fails the next simulated connection attempt.';
      case DemoModeScenario.sensorError:
        return 'Sets the simulated sensor to Error and opens the shared Sensor Error screen.';
      case DemoModeScenario.insufficientBreath:
        return 'Starts a simulated test and routes from BLOW to the Insufficient Breath error.';
      case DemoModeScenario.blowNotDetected:
        return 'Starts a simulated test and routes from BLOW to the Blow Not Detected error.';
      case DemoModeScenario.sensorExpired:
        return 'Sets the sensor state to Expired and opens the shared Sensor Expired screen.';
      case DemoModeScenario.deviceDisconnected:
        return 'Disconnects the device and returns to Home so the dashboard shows the disconnected status.';
    }
  }

  DemoErrorScenario? get errorScenario {
    switch (this) {
      case DemoModeScenario.successfulTest:
      case DemoModeScenario.alcoholDetected:
        return null;
      case DemoModeScenario.deviceConnectionError:
        return DemoErrorScenario.bluetoothConnectionFailed;
      case DemoModeScenario.sensorError:
        return DemoErrorScenario.sensorError;
      case DemoModeScenario.insufficientBreath:
        return DemoErrorScenario.insufficientBreath;
      case DemoModeScenario.blowNotDetected:
        return DemoErrorScenario.blowNotDetected;
      case DemoModeScenario.sensorExpired:
        return DemoErrorScenario.sensorExpired;
      case DemoModeScenario.deviceDisconnected:
        return DemoErrorScenario.deviceNotConnected;
    }
  }

  DemoScenarioDestination get launchDestination {
    switch (this) {
      case DemoModeScenario.successfulTest:
      case DemoModeScenario.alcoholDetected:
        return DemoScenarioDestination.deviceReady;
      case DemoModeScenario.deviceConnectionError:
        return DemoScenarioDestination.deviceDiscovery;
      case DemoModeScenario.sensorError:
      case DemoModeScenario.sensorExpired:
        return DemoScenarioDestination.errorScenario;
      case DemoModeScenario.insufficientBreath:
      case DemoModeScenario.blowNotDetected:
        return DemoScenarioDestination.blow;
      case DemoModeScenario.deviceDisconnected:
        return DemoScenarioDestination.home;
    }
  }

  DemoErrorScenario? get launchErrorScenario {
    switch (this) {
      case DemoModeScenario.sensorError:
        return DemoErrorScenario.sensorError;
      case DemoModeScenario.sensorExpired:
        return DemoErrorScenario.sensorExpired;
      default:
        return null;
    }
  }

  TestResultScenario get resultScenario {
    switch (this) {
      case DemoModeScenario.alcoholDetected:
        return TestState.scenarioB;
      default:
        return TestState.scenarioA;
    }
  }

  DeviceDemoScenario get deviceScenario {
    switch (this) {
      case DemoModeScenario.sensorError:
        return DeviceDemoScenario.sensorError;
      case DemoModeScenario.sensorExpired:
        return DeviceDemoScenario.sensorExpired;
      default:
        return DeviceDemoScenario.normal;
    }
  }

  bool get shouldConnectDevice {
    switch (this) {
      case DemoModeScenario.deviceConnectionError:
      case DemoModeScenario.deviceDisconnected:
        return false;
      default:
        return true;
    }
  }

  bool get startsTestImmediately {
    switch (this) {
      case DemoModeScenario.insufficientBreath:
      case DemoModeScenario.blowNotDetected:
        return true;
      default:
        return false;
    }
  }
}

extension DeviceDemoScenarioX on DeviceDemoScenario {
  String get label {
    switch (this) {
      case DeviceDemoScenario.normal:
        return 'Normal';
      case DeviceDemoScenario.sensorError:
        return 'Sensor Error';
      case DeviceDemoScenario.sensorExpired:
        return 'Sensor Expired';
    }
  }

  String get description {
    switch (this) {
      case DeviceDemoScenario.normal:
        return 'Simulates a healthy device and sensor that are ready for breath testing.';
      case DeviceDemoScenario.sensorError:
        return 'Simulates a recoverable sensor issue that requires a retry before testing.';
      case DeviceDemoScenario.sensorExpired:
        return 'Simulates an expired sensor that blocks new breath tests.';
    }
  }

  String get sensorStatus {
    switch (this) {
      case DeviceDemoScenario.normal:
        return DemoData.sensorStatus;
      case DeviceDemoScenario.sensorError:
        return 'Error';
      case DeviceDemoScenario.sensorExpired:
        return 'Expired';
    }
  }

  int get sensorLifePercentage {
    switch (this) {
      case DeviceDemoScenario.normal:
        return DemoData.sensorLifePercentage;
      case DeviceDemoScenario.sensorError:
        return 21;
      case DeviceDemoScenario.sensorExpired:
        return 0;
    }
  }

  bool get isRecoverable => this == DeviceDemoScenario.sensorError;

  bool get requiresReplacement => this == DeviceDemoScenario.sensorExpired;

  String? get blockingMessage {
    switch (this) {
      case DeviceDemoScenario.normal:
        return null;
      case DeviceDemoScenario.sensorError:
        return 'Sensor error detected. Retry before starting a new test.';
      case DeviceDemoScenario.sensorExpired:
        return 'Sensor replacement is required before starting a new test.';
    }
  }
}

class SimulatedDeviceSnapshot {
  final String deviceName;
  final String deviceId;
  final bool isConnected;
  final int batteryLevel;
  final DeviceDemoScenario demoScenario;
  final DateTime? lastConnectedAt;

  const SimulatedDeviceSnapshot({
    required this.deviceName,
    required this.deviceId,
    required this.isConnected,
    required this.batteryLevel,
    required this.demoScenario,
    required this.lastConnectedAt,
  });

  factory SimulatedDeviceSnapshot.initial() {
    return SimulatedDeviceSnapshot(
      deviceName: DemoData.deviceName,
      deviceId: DemoData.deviceId,
      isConnected: true,
      batteryLevel: DemoData.batteryPercentage,
      demoScenario: DeviceDemoScenario.normal,
      lastConnectedAt: DateTime.now().subtract(const Duration(minutes: 18)),
    );
  }

  int get sensorLifePercentage => demoScenario.sensorLifePercentage;

  String get connectionStatus => isConnected ? 'Connected' : 'Disconnected';

  String get bluetoothStatusText => isConnected
      ? 'Bluetooth On - Connected (Simulated)'
      : 'Bluetooth On - No Active Device Connection (Simulated)';

  String get sensorStatus => demoScenario.sensorStatus;

  bool get canStartBreathTest =>
      isConnected && demoScenario == DeviceDemoScenario.normal;

  bool get canRetrySensor => isConnected && demoScenario.isRecoverable;

  bool get needsSensorReplacement => demoScenario.requiresReplacement;

  String? get startBlockMessage {
    if (!isConnected) {
      return 'Connect the device before starting a new test.';
    }
    return demoScenario.blockingMessage;
  }

  SimulatedDeviceSnapshot copyWith({
    String? deviceName,
    String? deviceId,
    bool? isConnected,
    int? batteryLevel,
    DeviceDemoScenario? demoScenario,
    DateTime? lastConnectedAt,
    bool clearLastConnectedAt = false,
  }) {
    return SimulatedDeviceSnapshot(
      deviceName: deviceName ?? this.deviceName,
      deviceId: deviceId ?? this.deviceId,
      isConnected: isConnected ?? this.isConnected,
      batteryLevel: batteryLevel ?? this.batteryLevel,
      demoScenario: demoScenario ?? this.demoScenario,
      lastConnectedAt: clearLastConnectedAt
          ? null
          : lastConnectedAt ?? this.lastConnectedAt,
    );
  }
}

class SimulatedDeviceState extends ChangeNotifier {
  SimulatedDeviceState._();

  static final SimulatedDeviceState instance = SimulatedDeviceState._();

  SimulatedDeviceSnapshot _device = SimulatedDeviceSnapshot.initial();

  SimulatedDeviceSnapshot get device => _device;

  void reset() {
    _device = SimulatedDeviceSnapshot.initial();
    notifyListeners();
  }

  void connect() {
    _device = _device.copyWith(
      isConnected: true,
      lastConnectedAt: DateTime.now(),
    );
    final selectedScenario = DemoModeState.instance.selectedErrorScenario;
    if (selectedScenario == DemoErrorScenario.deviceNotConnected ||
        selectedScenario == DemoErrorScenario.bluetoothConnectionFailed) {
      DemoModeState.instance.clearScenario();
    }
    notifyListeners();
  }

  void disconnect() {
    _device = _device.copyWith(isConnected: false);
    notifyListeners();
  }

  void applyDemoState({
    required bool isConnected,
    required DeviceDemoScenario demoScenario,
  }) {
    _device = _device.copyWith(
      isConnected: isConnected,
      demoScenario: demoScenario,
      lastConnectedAt: isConnected ? DateTime.now() : _device.lastConnectedAt,
    );
    notifyListeners();
  }

  void retrySensor() {
    if (!_device.demoScenario.isRecoverable) {
      return;
    }
    _device = _device.copyWith(demoScenario: DeviceDemoScenario.normal);
    if (DemoModeState.instance.selectedErrorScenario ==
        DemoErrorScenario.sensorError) {
      DemoModeState.instance.clearScenario();
    }
    notifyListeners();
  }

  void setDemoScenario(DeviceDemoScenario scenario) {
    _device = _device.copyWith(demoScenario: scenario);
    notifyListeners();
  }
}

class DemoModeState extends ChangeNotifier {
  DemoModeState._();

  static final DemoModeState instance = DemoModeState._();

  DemoModeScenario _scenario = DemoModeScenario.successfulTest;
  bool _isActive = false;

  DemoModeScenario get scenario => _scenario;

  bool get isActive => _isActive;

  String get statusSummary => _isActive
      ? 'Active scenario: ${_scenario.label}'
      : 'Ready scenario: ${_scenario.label}';

  DemoErrorScenario? get selectedErrorScenario =>
      _isActive ? _scenario.errorScenario : null;

  bool get shouldFailConnection =>
      _isActive && _scenario == DemoModeScenario.deviceConnectionError;

  DemoErrorScenario? get activeBreathSampleError {
    if (!_isActive) {
      return null;
    }

    switch (_scenario) {
      case DemoModeScenario.insufficientBreath:
        return DemoErrorScenario.insufficientBreath;
      case DemoModeScenario.blowNotDetected:
        return DemoErrorScenario.blowNotDetected;
      default:
        return null;
    }
  }

  DemoErrorScenario? blockingScenarioForDevice(SimulatedDeviceSnapshot device) {
    if (!_isActive) {
      return null;
    }

    switch (_scenario) {
      case DemoModeScenario.sensorError:
        return device.demoScenario == DeviceDemoScenario.sensorError
            ? DemoErrorScenario.sensorError
            : null;
      case DemoModeScenario.sensorExpired:
        return device.demoScenario == DeviceDemoScenario.sensorExpired
            ? DemoErrorScenario.sensorExpired
            : null;
      default:
        return null;
    }
  }

  void clearScenario({
    bool syncDeviceState = false,
    bool clearActiveTest = false,
  }) {
    _scenario = DemoModeScenario.successfulTest;
    _isActive = false;
    TestState.setSelectedScenario(TestState.scenarioA);
    if (clearActiveTest) {
      TestState.clearActiveTest();
    }
    if (syncDeviceState) {
      SimulatedDeviceState.instance.applyDemoState(
        isConnected: true,
        demoScenario: DeviceDemoScenario.normal,
      );
    }
    notifyListeners();
  }

  void startScenario(DemoModeScenario scenario) {
    _scenario = scenario;
    _isActive = true;
    TestState.clearActiveTest();
    TestState.setSelectedScenario(scenario.resultScenario);
    SimulatedDeviceState.instance.applyDemoState(
      isConnected: scenario.shouldConnectDevice,
      demoScenario: scenario.deviceScenario,
    );
    if (scenario.startsTestImmediately) {
      TestState.startTest(TestState.selectedScenario);
    }

    notifyListeners();
  }

  void resolveScenario(DemoErrorScenario scenario) {
    if (selectedErrorScenario != scenario) {
      return;
    }

    if (scenario == DemoErrorScenario.sensorExpired) {
      return;
    }

    clearScenario();
  }

  void reset() {
    clearScenario(syncDeviceState: true, clearActiveTest: true);
  }
}

class DemoSettingsSnapshot {
  final bool testResultNotificationsEnabled;
  final bool deviceStatusNotificationsEnabled;

  const DemoSettingsSnapshot({
    required this.testResultNotificationsEnabled,
    required this.deviceStatusNotificationsEnabled,
  });

  const DemoSettingsSnapshot.initial()
    : testResultNotificationsEnabled = true,
      deviceStatusNotificationsEnabled = true;

  DemoSettingsSnapshot copyWith({
    bool? testResultNotificationsEnabled,
    bool? deviceStatusNotificationsEnabled,
  }) {
    return DemoSettingsSnapshot(
      testResultNotificationsEnabled:
          testResultNotificationsEnabled ?? this.testResultNotificationsEnabled,
      deviceStatusNotificationsEnabled:
          deviceStatusNotificationsEnabled ??
          this.deviceStatusNotificationsEnabled,
    );
  }
}

class DemoSettingsState extends ChangeNotifier {
  DemoSettingsState._();

  static final DemoSettingsState instance = DemoSettingsState._();

  DemoSettingsSnapshot _settings = const DemoSettingsSnapshot.initial();

  DemoSettingsSnapshot get settings => _settings;

  bool get testResultNotificationsEnabled =>
      _settings.testResultNotificationsEnabled;

  bool get deviceStatusNotificationsEnabled =>
      _settings.deviceStatusNotificationsEnabled;

  void setTestResultNotificationsEnabled(bool value) {
    _settings = _settings.copyWith(testResultNotificationsEnabled: value);
    notifyListeners();
  }

  void setDeviceStatusNotificationsEnabled(bool value) {
    _settings = _settings.copyWith(deviceStatusNotificationsEnabled: value);
    notifyListeners();
  }

  void reset() {
    _settings = const DemoSettingsSnapshot.initial();
    notifyListeners();
  }
}

class TestHistoryRecord {
  final String testId;
  final String referenceNumber;
  final DateTime dateTime;
  final String officerName;
  final String deviceId;
  final double alcoholReading;
  final String resultStatus;
  final String sensorStatus;
  final String cleaningStatus;
  final int? fineAmount;
  final String? paymentStatus;

  const TestHistoryRecord({
    required this.testId,
    required this.referenceNumber,
    required this.dateTime,
    required this.officerName,
    required this.deviceId,
    required this.alcoholReading,
    required this.resultStatus,
    required this.sensorStatus,
    required this.cleaningStatus,
    required this.fineAmount,
    required this.paymentStatus,
  });
}

/// Simple device connection state manager for demo purposes.
/// In production, this would be replaced with real device connectivity.
class DeviceConnectionState {
  /// Check if device is currently connected.
  static bool get isConnected =>
      SimulatedDeviceState.instance.device.isConnected;

  /// Connect the device (demo only).
  static void connect() {
    SimulatedDeviceState.instance.connect();
  }

  /// Disconnect the device (demo only).
  static void disconnect() {
    SimulatedDeviceState.instance.disconnect();
  }

  /// Toggle device connection state (demo only).
  static void toggle() {
    if (isConnected) {
      disconnect();
      return;
    }
    connect();
  }
}

/// Represents a test result scenario for demo purposes.
class TestResultScenario {
  final String label;
  final double reading;
  final String status;
  final int? fineAmount;
  final String? paymentStatus;

  const TestResultScenario({
    required this.label,
    required this.reading,
    required this.status,
    required this.fineAmount,
    required this.paymentStatus,
  });

  bool get supportsFineCollection =>
      fineAmount != null && paymentStatus != null;
}

/// Manages active test state during breath testing workflow.
class ActiveTest {
  final String testId;
  final DateTime startTime;
  final TestResultScenario scenario;

  ActiveTest({
    required this.testId,
    required this.startTime,
    required this.scenario,
  });

  String get referenceNumber => testId.split('-').last;
}

/// Test state management singleton for demo purposes.
class TestState {
  static ActiveTest? _activeTest;
  static TestResultScenario _selectedScenario = TestState._scenarioA;
  static final ValueNotifier<int> _changes = ValueNotifier<int>(0);
  static int _changeVersion = 0;
  static List<TestHistoryRecord> _history = List<TestHistoryRecord>.of(
    DemoData._buildHistory(),
  );
  static String? _persistedActiveTestId;

  /// Scenario A: 0.00 mg/L - No Alcohol Detected
  static const TestResultScenario _scenarioA = TestResultScenario(
    label: 'Scenario A: No Alcohol',
    reading: 0.00,
    status: TestResultStatus.noAlcoholDetected,
    fineAmount: null,
    paymentStatus: null,
  );

  /// Scenario B: 0.05 mg/L - Alcohol Detected
  static const TestResultScenario _scenarioB = TestResultScenario(
    label: 'Scenario B: Alcohol Detected',
    reading: 0.05,
    status: TestResultStatus.alcoholDetected,
    fineAmount: DemoData.defaultFineAmount,
    paymentStatus: DemoData.paymentStatusPending,
  );

  /// Get active test or null if no test is in progress.
  static ActiveTest? get activeTest => _activeTest;

  /// Get the selected result scenario.
  static TestResultScenario get selectedScenario => _selectedScenario;

  /// Listen for shared test-state updates, including local history changes.
  static ValueListenable<int> get listenable => _changes;

  /// Get the shared local test history in most-recent-first order.
  static List<TestHistoryRecord> get history =>
      List<TestHistoryRecord>.unmodifiable(_history);

  /// Start a new test with a unique Test ID.
  static void startTest(TestResultScenario scenario) {
    _activeTest = ActiveTest(
      testId: _generateTestId(),
      startTime: DateTime.now(),
      scenario: scenario,
    );
    _selectedScenario = scenario;
    _persistedActiveTestId = null;
    _notifyListeners();
  }

  /// Set the selected scenario for the next test.
  static void setSelectedScenario(TestResultScenario scenario) {
    _selectedScenario = scenario;
    _notifyListeners();
  }

  /// Get Scenario A reference.
  static TestResultScenario get scenarioA => _scenarioA;

  /// Get Scenario B reference.
  static TestResultScenario get scenarioB => _scenarioB;

  /// Clear the active test (e.g., after test complete or cancellation).
  static void clearActiveTest() {
    _activeTest = null;
    _persistedActiveTestId = null;
    _notifyListeners();
  }

  /// Persist the active test into the shared local history exactly once.
  static void persistActiveTestToHistory() {
    final activeTest = _activeTest;
    if (activeTest == null || _persistedActiveTestId == activeTest.testId) {
      return;
    }

    final record = _buildHistoryRecordFromActiveTest(activeTest);
    _history.removeWhere((existing) => existing.testId == record.testId);
    _history.insert(0, record);
    _persistedActiveTestId = activeTest.testId;
    _notifyListeners();
  }

  /// Reset local testing workflow state for a new demo session.
  static void reset() {
    _activeTest = null;
    _selectedScenario = _scenarioA;
    _history = List<TestHistoryRecord>.of(DemoData._buildHistory());
    _persistedActiveTestId = null;
    _notifyListeners();
  }

  /// Generate a unique Test ID in format: TEST-YYYYMMDD-HHMMSS-XXXX
  static String _generateTestId() {
    final now = DateTime.now();
    final year = now.year.toString();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    final second = now.second.toString().padLeft(2, '0');
    final randomSuffix = (DateTime.now().millisecond % 10000)
        .toString()
        .padLeft(4, '0');

    return 'TEST-$year$month$day-$hour$minute$second-$randomSuffix';
  }

  static TestHistoryRecord _buildHistoryRecordFromActiveTest(
    ActiveTest activeTest,
  ) {
    final device = SimulatedDeviceState.instance.device;

    return TestHistoryRecord(
      testId: activeTest.testId,
      referenceNumber: activeTest.referenceNumber,
      dateTime: activeTest.startTime,
      officerName: DemoData.userName,
      deviceId: device.deviceId,
      alcoholReading: activeTest.scenario.reading,
      resultStatus: activeTest.scenario.status,
      sensorStatus: device.sensorStatus,
      cleaningStatus: DemoData.cleaningStatusComplete,
      fineAmount: activeTest.scenario.fineAmount,
      paymentStatus: activeTest.scenario.paymentStatus,
    );
  }

  static void _notifyListeners() {
    _changes.value = ++_changeVersion;
  }
}

class DemoData {
  DemoData._();

  // Officer Information
  static const String userName = 'Demo Officer';
  static const String userId = 'officer.demo';
  static const String organization = 'Police Department';
  static const String role = 'Officer';
  static const String applicationMode = 'Demonstration';
  static const String officerName = userName;
  static const String department = organization;

  // Application Information
  static const String applicationName =
      'TANITA Alcohol Detection & Monitoring System';
  static const String demonstrationBuildLabel = 'DEMONSTRATION BUILD';
  static const String applicationVersion = '1.0.0+1';
  static const String noLiveDeviceStatement =
      'No live device is connected. All device and Bluetooth states in this build are simulated.';
  static const int defaultFineAmount = 2000;
  static const String paymentStatusPending = 'Pending';
  static const String dummyFinePaymentMessage =
      'This is a demonstration QR code. No real payment will be processed.';
  static const String demoFineQrAssetPath = 'assets/images/demo_fine_qr.png';

  static const Map<DemoErrorScenario, DemoErrorScenarioConfig>
  errorScenarioConfigs = {
    DemoErrorScenario.deviceNotConnected: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.deviceNotConnected,
      scenarioKey: 'device-not-connected',
      errorCode: 'DEMO-001',
      title: 'Device Not Connected',
      explanation: 'Connect a TANITA device before starting the test.',
      recommendedAction:
          'Open the simulated connection flow and connect the device before retrying the test.',
      primaryButtonLabel: 'Connect Device',
      secondaryButtonLabel: 'Return Home',
      retryBehaviour:
          'Returns to device discovery and clears the selected Device Not Connected demo scenario.',
      isStartTestPermitted: false,
      primaryAction: DemoErrorAction.connectDevice,
      secondaryAction: DemoErrorAction.returnHome,
    ),
    DemoErrorScenario.bluetoothConnectionFailed: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.bluetoothConnectionFailed,
      scenarioKey: 'bluetooth-connection-failed',
      errorCode: 'DEMO-002',
      title: 'Bluetooth Connection Failed',
      explanation: 'The simulated device connection could not be completed.',
      recommendedAction:
          'Retry the simulated connection workflow or cancel back to device discovery.',
      primaryButtonLabel: 'Retry Connection',
      secondaryButtonLabel: 'Cancel',
      retryBehaviour:
          'Restarts the simulated connection progress step after clearing the selected connection failure.',
      isStartTestPermitted: false,
      primaryAction: DemoErrorAction.retryConnection,
      secondaryAction: DemoErrorAction.cancelConnection,
    ),
    DemoErrorScenario.sensorError: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.sensorError,
      scenarioKey: 'sensor-error',
      errorCode: 'DEMO-003',
      title: 'Sensor Error',
      explanation: 'The sensor is not ready for testing.',
      recommendedAction:
          'Retry the simulated sensor state reset or review device details before testing.',
      primaryButtonLabel: 'Retry',
      secondaryButtonLabel: 'View Device Details',
      retryBehaviour:
          'Clears the selected Sensor Error scenario and returns to the device-ready step.',
      isStartTestPermitted: false,
      primaryAction: DemoErrorAction.retrySensor,
      secondaryAction: DemoErrorAction.viewDeviceDetails,
    ),
    DemoErrorScenario.blowNotDetected: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.blowNotDetected,
      scenarioKey: 'blow-not-detected',
      errorCode: 'DEMO-004',
      title: 'Blow Not Detected',
      explanation: 'No breath sample was detected.',
      recommendedAction:
          'Try the blow step again or cancel the active simulated test.',
      primaryButtonLabel: 'Try Again',
      secondaryButtonLabel: 'Cancel Test',
      retryBehaviour:
          'Clears the selected blow error and returns to the blow step while keeping the active test open.',
      isStartTestPermitted: true,
      primaryAction: DemoErrorAction.retryBreathSample,
      secondaryAction: DemoErrorAction.cancelTest,
    ),
    DemoErrorScenario.insufficientBreath: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.insufficientBreath,
      scenarioKey: 'insufficient-breath',
      errorCode: 'DEMO-005',
      title: 'Insufficient Breath',
      explanation: 'The breath sample was not sufficient for analysis.',
      recommendedAction:
          'Repeat the simulated blow step or cancel the active test.',
      primaryButtonLabel: 'Repeat Blow',
      secondaryButtonLabel: 'Cancel Test',
      retryBehaviour:
          'Clears the selected insufficient-breath error and returns to the blow step while keeping the active test open.',
      isStartTestPermitted: true,
      primaryAction: DemoErrorAction.retryBreathSample,
      secondaryAction: DemoErrorAction.cancelTest,
    ),
    DemoErrorScenario.sensorExpired: DemoErrorScenarioConfig(
      scenario: DemoErrorScenario.sensorExpired,
      scenarioKey: 'sensor-expired',
      errorCode: 'DEMO-006',
      title: 'Sensor Expired',
      explanation: 'Sensor replacement is required before another test.',
      recommendedAction:
          'View device details for the simulated sensor status or return home.',
      primaryButtonLabel: 'View Device Details',
      secondaryButtonLabel: 'Return Home',
      retryBehaviour:
          'Retry Test is disabled. Navigate to device details or return home to exit the blocked flow.',
      isStartTestPermitted: false,
      primaryAction: DemoErrorAction.viewDeviceDetails,
      secondaryAction: DemoErrorAction.returnHome,
    ),
  };

  // Device Information
  static const String deviceId = 'TANITA-THA-001';
  static const String deviceName = 'TANITA SD-550';
  static const String deviceStatus = 'DEMO - Connected';
  static const int batteryPercentage = 82;
  static const int sensorLifePercentage = 94;
  static const String sensorStatus = 'Normal';
  static const String sensorStatusDemo = 'DEMO - Normal';

  // Test Metadata
  static const String cleaningStatusComplete = 'Complete';

  // Today's Statistics
  static int get todaysTestCount {
    final today = _dateOnly(DateTime.now());
    return history
        .where((record) => _dateOnly(record.dateTime) == today)
        .length;
  }

  static String get lastResultValue => history.isEmpty
      ? '0.00'
      : history.first.alcoholReading.toStringAsFixed(2);

  static const String lastResultUnit = 'mg/L';
  static String get lastResultStatus => history.isEmpty
      ? TestResultStatus.noAlcoholDetected
      : history.first.resultStatus;
  static String get lastResultStatusDemo => 'DEMO - $lastResultStatus';

  static String formatFineAmount(int amount) {
    final amountText = amount.toString();
    if (amountText.length <= 3) {
      return '\u20B9$amountText';
    }

    final lastThree = amountText.substring(amountText.length - 3);
    final leading = amountText.substring(0, amountText.length - 3);
    final formattedLeading = leading.replaceAllMapped(
      RegExp(r'\B(?=(\d{2})+(?!\d))'),
      (_) => ',',
    );

    return '\u20B9$formattedLeading,$lastThree';
  }

  // Demo Labels
  static const String simStatus = 'SIMULATED';
  static const String simReadingLabel = 'SIMULATED reading';
  static const String demoLabel = 'DEMO';

  static const DemoDevice demoDevice = DemoDevice(
    name: deviceName,
    connectionState: deviceStatus,
    isConnected: true,
  );

  static const DemoReading reading = DemoReading(
    value: 0.035,
    status: 'SIMULATED - Below threshold',
  );

  static List<TestHistoryRecord> get history => TestState.history;

  static DemoErrorScenarioConfig errorScenarioConfig(
    DemoErrorScenario scenario,
  ) {
    return errorScenarioConfigs[scenario]!;
  }

  static TestHistoryRecord? historyRecordById(String testId) {
    for (final record in history) {
      if (record.testId == testId) {
        return record;
      }
    }
    return null;
  }

  static List<TestHistoryRecord> _buildHistory() {
    final today = _dateOnly(DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));
    final twoDaysAgo = today.subtract(const Duration(days: 2));
    final fourDaysAgo = today.subtract(const Duration(days: 4));
    final sixDaysAgo = today.subtract(const Duration(days: 6));

    return [
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0001',
        referenceNumber: 'REF-260813-001',
        dateTime: _atTime(today, 9, 45),
        officerName: officerName,
        deviceId: deviceId,
        alcoholReading: 0.00,
        resultStatus: TestResultStatus.noAlcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: null,
        paymentStatus: null,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0002',
        referenceNumber: 'REF-260813-002',
        dateTime: _atTime(today, 9, 10),
        officerName: 'Officer Smith',
        deviceId: deviceId,
        alcoholReading: 0.02,
        resultStatus: TestResultStatus.alcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: defaultFineAmount,
        paymentStatus: paymentStatusPending,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0003',
        referenceNumber: 'REF-260813-003',
        dateTime: _atTime(today, 8, 30),
        officerName: 'Officer James',
        deviceId: deviceId,
        alcoholReading: 0.00,
        resultStatus: TestResultStatus.noAlcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: null,
        paymentStatus: null,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0004',
        referenceNumber: 'REF-260812-001',
        dateTime: _atTime(yesterday, 16, 20),
        officerName: 'Officer Davis',
        deviceId: deviceId,
        alcoholReading: 0.03,
        resultStatus: TestResultStatus.alcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: defaultFineAmount,
        paymentStatus: paymentStatusPending,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0005',
        referenceNumber: 'REF-260812-002',
        dateTime: _atTime(yesterday, 10, 5),
        officerName: officerName,
        deviceId: deviceId,
        alcoholReading: 0.00,
        resultStatus: TestResultStatus.noAlcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: null,
        paymentStatus: null,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0006',
        referenceNumber: 'REF-260811-001',
        dateTime: _atTime(twoDaysAgo, 18, 40),
        officerName: 'Officer Taylor',
        deviceId: deviceId,
        alcoholReading: 0.01,
        resultStatus: TestResultStatus.noAlcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: null,
        paymentStatus: null,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0007',
        referenceNumber: 'REF-260809-001',
        dateTime: _atTime(fourDaysAgo, 14, 15),
        officerName: 'Officer Patel',
        deviceId: deviceId,
        alcoholReading: 0.05,
        resultStatus: TestResultStatus.alcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: defaultFineAmount,
        paymentStatus: paymentStatusPending,
      ),
      TestHistoryRecord(
        testId: 'TEST-HISTORY-0008',
        referenceNumber: 'REF-260807-001',
        dateTime: _atTime(sixDaysAgo, 7, 55),
        officerName: 'Officer Davis',
        deviceId: deviceId,
        alcoholReading: 0.00,
        resultStatus: TestResultStatus.noAlcoholDetected,
        sensorStatus: sensorStatus,
        cleaningStatus: cleaningStatusComplete,
        fineAmount: null,
        paymentStatus: null,
      ),
    ];
  }

  static DateTime _atTime(DateTime date, int hour, int minute) {
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  static DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
