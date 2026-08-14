import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/mock/demo_data.dart';
import '../../core/router/app_routes.dart';
import 'widgets/app_ui_components.dart';

class ErrorScenarioScreen extends StatelessWidget {
  final String? scenarioKey;

  const ErrorScenarioScreen({super.key, this.scenarioKey});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final scenario = DemoErrorScenarioX.fromKey(scenarioKey);

    if (scenario == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error Scenario')),
        body: SafeArea(
          child: AppEmptyState(
            icon: Icons.error_outline,
            title: 'Scenario Not Available',
            message:
                'The requested demonstration error scenario was not found. Return home or open Demo Mode to choose a valid scenario.',
            primaryLabel: 'Open Demo Mode',
            onPrimaryPressed: () => context.go(AppRoutes.demoMode),
            primaryIcon: Icons.science_outlined,
            secondaryLabel: 'Return Home',
            onSecondaryPressed: () => context.go(AppRoutes.home),
            secondaryIcon: Icons.home_outlined,
          ),
        ),
      );
    }

    final config = DemoData.errorScenarioConfig(scenario);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Scenario'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AppDemoBanner(label: 'DEMO / SIMULATED ERROR SCENARIO'),
                  const SizedBox(height: 24),
                  Icon(
                    _iconForScenario(scenario),
                    size: 80,
                    color: colorScheme.error,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    config.title,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    config.errorCode,
                    textAlign: TextAlign.center,
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.outline,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    config.explanation,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    config.recommendedAction,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.outline,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppSectionCard(
                    title: 'Scenario Details',
                    child: Column(
                      children: [
                        AppInfoRow(
                          label: 'Scenario Key',
                          value: config.scenarioKey,
                          monospace: true,
                        ),
                        AppInfoRow(
                          label: 'Retry Behaviour',
                          value: config.retryBehaviour,
                        ),
                        AppInfoRow(
                          label: 'Start Test Permitted',
                          value: config.isStartTestPermitted ? 'Yes' : 'No',
                          leadingIcon: config.isStartTestPermitted
                              ? Icons.check_circle_outline
                              : Icons.block_outlined,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () =>
                        _handleAction(context, scenario, config.primaryAction),
                    icon: Icon(_iconForAction(config.primaryAction)),
                    label: Text(config.primaryButtonLabel),
                  ),
                  if (config.secondaryAction != null &&
                      config.secondaryButtonLabel != null) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _handleAction(
                        context,
                        scenario,
                        config.secondaryAction!,
                      ),
                      icon: Icon(_iconForAction(config.secondaryAction!)),
                      label: Text(config.secondaryButtonLabel!),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void _handleAction(
    BuildContext context,
    DemoErrorScenario scenario,
    DemoErrorAction action,
  ) {
    switch (action) {
      case DemoErrorAction.connectDevice:
        DemoModeState.instance.resolveScenario(scenario);
        context.go(AppRoutes.deviceDiscovery);
        return;
      case DemoErrorAction.retryConnection:
        DemoModeState.instance.resolveScenario(scenario);
        context.go(AppRoutes.deviceConnectionProgress);
        return;
      case DemoErrorAction.retrySensor:
        SimulatedDeviceState.instance.retrySensor();
        DemoModeState.instance.resolveScenario(scenario);
        context.go(AppRoutes.deviceReady);
        return;
      case DemoErrorAction.retryBreathSample:
        DemoModeState.instance.resolveScenario(scenario);
        context.go(AppRoutes.blow);
        return;
      case DemoErrorAction.viewDeviceDetails:
        context.go(AppRoutes.device);
        return;
      case DemoErrorAction.returnHome:
        TestState.clearActiveTest();
        context.go(AppRoutes.home);
        return;
      case DemoErrorAction.cancelConnection:
        context.go(AppRoutes.deviceDiscovery);
        return;
      case DemoErrorAction.cancelTest:
        TestState.clearActiveTest();
        context.go(AppRoutes.home);
        return;
    }
  }

  static IconData _iconForScenario(DemoErrorScenario scenario) {
    switch (scenario) {
      case DemoErrorScenario.deviceNotConnected:
        return Icons.bluetooth_disabled;
      case DemoErrorScenario.bluetoothConnectionFailed:
        return Icons.bluetooth_searching;
      case DemoErrorScenario.sensorError:
        return Icons.sensors_off_outlined;
      case DemoErrorScenario.blowNotDetected:
        return Icons.air_outlined;
      case DemoErrorScenario.insufficientBreath:
        return Icons.wind_power_outlined;
      case DemoErrorScenario.sensorExpired:
        return Icons.warning_amber_rounded;
    }
  }

  static IconData _iconForAction(DemoErrorAction action) {
    switch (action) {
      case DemoErrorAction.connectDevice:
        return Icons.bluetooth_searching;
      case DemoErrorAction.retryConnection:
        return Icons.refresh;
      case DemoErrorAction.retrySensor:
        return Icons.refresh;
      case DemoErrorAction.retryBreathSample:
        return Icons.replay;
      case DemoErrorAction.viewDeviceDetails:
        return Icons.memory_outlined;
      case DemoErrorAction.returnHome:
        return Icons.home_outlined;
      case DemoErrorAction.cancelConnection:
        return Icons.close;
      case DemoErrorAction.cancelTest:
        return Icons.cancel_outlined;
    }
  }
}
