import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class DeviceReadyScreen extends StatelessWidget {
  const DeviceReadyScreen({super.key});

  void _handleBeginTest(BuildContext context) {
    final device = SimulatedDeviceState.instance.device;
    final blockingScenario = DemoModeState.instance.blockingScenarioForDevice(
      device,
    );
    if (blockingScenario != null) {
      context.push(AppRoutes.errorScenarioPath(blockingScenario.scenarioKey));
      return;
    }

    if (!device.canStartBreathTest) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(device.startBlockMessage ?? 'Device is not ready.'),
        ),
      );
      return;
    }

    TestState.startTest(TestState.selectedScenario);
    context.push(AppRoutes.wait);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: SimulatedDeviceState.instance,
      builder: (context, _) {
        final device = SimulatedDeviceState.instance.device;

        return Scaffold(
          appBar: AppBar(title: const Text('Device Ready'), centerTitle: true),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: device.canStartBreathTest
                          ? colorScheme.tertiaryContainer.withAlpha(102)
                          : colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      device.canStartBreathTest
                          ? Icons.check_circle
                          : Icons.info_outline,
                      size: 80,
                      color: device.canStartBreathTest
                          ? colorScheme.tertiary
                          : colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    device.canStartBreathTest
                        ? 'Device is Ready'
                        : 'Device Requires Attention',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    device.startBlockMessage ??
                        'System is calibrated and ready for a breath test.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Column(
                      children: [
                        _InfoRow(
                          label: 'Device ID',
                          value: device.deviceId,
                          colorScheme: colorScheme,
                          textTheme: textTheme,
                        ),
                        _InfoRow(
                          label: 'Connection Status',
                          value: device.connectionStatus,
                          colorScheme: colorScheme,
                          textTheme: textTheme,
                        ),
                        _InfoRow(
                          label: 'Sensor Status',
                          value: device.sensorStatus,
                          colorScheme: colorScheme,
                          textTheme: textTheme,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 14,
                          color: colorScheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'DEMO - SIMULATED device status',
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (device.canStartBreathTest)
                    ElevatedButton.icon(
                      onPressed: () => _handleBeginTest(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Begin Breath Test'),
                    )
                  else if (!device.isConnected)
                    ElevatedButton.icon(
                      onPressed: () => context.push(AppRoutes.deviceDiscovery),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.bluetooth_searching),
                      label: const Text('Connect Device'),
                    )
                  else if (device.canRetrySensor)
                    ElevatedButton.icon(
                      onPressed: SimulatedDeviceState.instance.retrySensor,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () => context.go(AppRoutes.device),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.memory_outlined),
                      label: const Text('View Device and Sensor'),
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.go(AppRoutes.home),
                    child: const Text('Return Home'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
          ),
          Text(
            value,
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
