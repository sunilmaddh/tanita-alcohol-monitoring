import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class DemoModeScreen extends StatelessWidget {
  const DemoModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge([
        DemoModeState.instance,
        SimulatedDeviceState.instance,
      ]),
      builder: (context, _) {
        final demoMode = DemoModeState.instance;
        final device = SimulatedDeviceState.instance.device;

        return Scaffold(
          appBar: AppBar(title: const Text('Demo Mode'), centerTitle: true),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DEMO MODE FOR PRESENTATION FLOW',
                        style: textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Each scenario uses shared simulated device and test state. No live hardware, Bluetooth permission, or backend service is required.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _ActiveScenarioCard(
                  scenario: demoMode.scenario,
                  isActive: demoMode.isActive,
                  device: device,
                ),
                const SizedBox(height: 20),
                Text(
                  'Scenario Options',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                for (final scenario in DemoModeScenario.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ScenarioCard(
                      scenario: scenario,
                      isCurrent: demoMode.scenario == scenario,
                      isActive:
                          demoMode.isActive && demoMode.scenario == scenario,
                      onStart: () => _startScenario(context, scenario),
                    ),
                  ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => _resetDemoState(context),
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Reset Demo State'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.go(AppRoutes.home),
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Return to Home'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _startScenario(BuildContext context, DemoModeScenario scenario) {
    DemoModeState.instance.startScenario(scenario);

    switch (scenario.launchDestination) {
      case DemoScenarioDestination.home:
        context.go(AppRoutes.home);
        return;
      case DemoScenarioDestination.deviceDiscovery:
        context.go(AppRoutes.deviceDiscovery);
        return;
      case DemoScenarioDestination.deviceReady:
        context.go(AppRoutes.deviceReady);
        return;
      case DemoScenarioDestination.blow:
        context.go(AppRoutes.blow);
        return;
      case DemoScenarioDestination.errorScenario:
        final errorScenario = scenario.launchErrorScenario;
        if (errorScenario == null) {
          context.go(AppRoutes.home);
          return;
        }
        context.go(AppRoutes.errorScenarioPath(errorScenario.scenarioKey));
        return;
    }
  }

  void _resetDemoState(BuildContext context) {
    DemoModeState.instance.reset();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Demo state reset to connected device, normal sensor, and Successful Test.',
        ),
      ),
    );
  }
}

class _ActiveScenarioCard extends StatelessWidget {
  final DemoModeScenario scenario;
  final bool isActive;
  final SimulatedDeviceSnapshot device;

  const _ActiveScenarioCard({
    required this.scenario,
    required this.isActive,
    required this.device,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isActive ? 'Current Active Scenario' : 'Default Reset State',
            style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            scenario.label,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            scenario.description,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.outline,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          _StatusRow(label: 'Connection', value: device.connectionStatus),
          _StatusRow(label: 'Bluetooth', value: device.bluetoothStatusText),
          _StatusRow(label: 'Sensor', value: device.sensorStatus),
          _StatusRow(
            label: 'Configured Result',
            value:
                '${scenario.resultScenario.reading.toStringAsFixed(2)} mg/L • ${scenario.resultScenario.status}',
          ),
        ],
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  final DemoModeScenario scenario;
  final bool isCurrent;
  final bool isActive;
  final VoidCallback onStart;

  const _ScenarioCard({
    required this.scenario,
    required this.isCurrent,
    required this.isActive,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isCurrent ? colorScheme.primary : colorScheme.outlineVariant,
          width: isCurrent ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scenario.label,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      scenario.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.outline,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              if (isActive || isCurrent) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? colorScheme.secondaryContainer
                        : colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    isActive ? 'ACTIVE' : 'SELECTED',
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isActive
                          ? colorScheme.onSecondaryContainer
                          : colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          _StatusRow(
            label: 'Result',
            value:
                '${scenario.resultScenario.reading.toStringAsFixed(2)} mg/L • ${scenario.resultScenario.status}',
          ),
          _StatusRow(
            label: 'Device State',
            value: scenario.shouldConnectDevice
                ? scenario.deviceScenario.label
                : 'Disconnected',
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start Scenario'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatusRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.outline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
