import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class DeviceScreen extends StatelessWidget {
  const DeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: SimulatedDeviceState.instance,
      builder: (context, _) {
        final device = SimulatedDeviceState.instance.device;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Device and Sensor'),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AppDemoBanner(label: 'DEMO / SIMULATED DEVICE STATE'),
                  const SizedBox(height: 20),
                  _StatusBanner(
                    device: device,
                    colorScheme: colorScheme,
                    textTheme: textTheme,
                  ),
                  const SizedBox(height: 20),
                  AppSectionCard(
                    title: 'Device Information',
                    child: Column(
                      children: [
                        AppInfoRow(
                          label: 'Device Name',
                          value: device.deviceName,
                        ),
                        AppInfoRow(
                          label: 'Device ID',
                          value: device.deviceId,
                          monospace: true,
                        ),
                        AppInfoRow(
                          label: 'Connection Status',
                          value: device.connectionStatus,
                          leadingIcon: device.isConnected
                              ? Icons.bluetooth_connected
                              : Icons.bluetooth_disabled,
                        ),
                        AppInfoRow(
                          label: 'Bluetooth Status',
                          value: device.bluetoothStatusText,
                          leadingIcon: Icons.bluetooth,
                        ),
                        AppInfoRow(
                          label: 'Last Connected',
                          value: _formatLastConnected(device.lastConnectedAt),
                          leadingIcon: Icons.access_time,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppSectionCard(
                    title: 'Sensor Information',
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppMetricTile(
                                icon: Icons.battery_std,
                                label: 'Battery Level',
                                value: '${device.batteryLevel}%',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: AppMetricTile(
                                icon: Icons.sensors,
                                label: 'Sensor Life',
                                value: '${device.sensorLifePercentage}%',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        AppInfoRow(
                          label: 'Sensor Status',
                          value: device.sensorStatus,
                          leadingIcon: _sensorIconFor(device.demoScenario),
                          emphasizeValue: true,
                        ),
                        if (device.needsSensorReplacement)
                          AppInfoRow(
                            label: 'Replace Sensor',
                            value: 'Required',
                            leadingIcon: Icons.build_outlined,
                          ),
                        if (device.needsSensorReplacement) ...[
                          const SizedBox(height: 12),
                          _NoticeCard(
                            message:
                                'Sensor replacement is required before starting a new test.',
                            icon: Icons.build_circle_outlined,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                        ] else if (device.demoScenario.isRecoverable) ...[
                          const SizedBox(height: 12),
                          _NoticeCard(
                            message:
                                'Sensor error detected. Retry before starting a new test.',
                            icon: Icons.error_outline,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (device.isConnected)
                    FilledButton.tonalIcon(
                      onPressed: () {
                        DeviceConnectionState.disconnect();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Device disconnected in simulation mode.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.link_off),
                      label: const Text('Disconnect Device'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () => context.push(AppRoutes.deviceDiscovery),
                      icon: const Icon(Icons.bluetooth_searching),
                      label: const Text('Connect Device'),
                    ),
                  const SizedBox(height: 12),
                  if (device.canStartBreathTest)
                    ElevatedButton.icon(
                      onPressed: () => context.push(AppRoutes.deviceReady),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start Breath Test'),
                    )
                  else if (device.canRetrySensor)
                    ElevatedButton.icon(
                      onPressed: SimulatedDeviceState.instance.retrySensor,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    )
                  else if (!device.isConnected)
                    FilledButton.tonalIcon(
                      onPressed: null,
                      icon: const Icon(Icons.block_outlined),
                      label: const Text('Start Breath Test Unavailable'),
                    )
                  else
                    FilledButton.tonalIcon(
                      onPressed: null,
                      icon: const Icon(Icons.warning_amber_rounded),
                      label: const Text('Sensor Replacement Required'),
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.push(AppRoutes.demoMode),
                    icon: const Icon(Icons.science_outlined),
                    label: const Text('Open Demo Mode'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.push(AppRoutes.settings),
                    icon: const Icon(Icons.settings_outlined),
                    label: const Text('Open Settings'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.go(AppRoutes.home),
                    icon: const Icon(Icons.home_outlined),
                    label: const Text('Go to Home Tab'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static String _formatLastConnected(DateTime? lastConnectedAt) {
    if (lastConnectedAt == null) {
      return 'No connection recorded';
    }

    final year = lastConnectedAt.year.toString().padLeft(4, '0');
    final month = lastConnectedAt.month.toString().padLeft(2, '0');
    final day = lastConnectedAt.day.toString().padLeft(2, '0');
    final hour = lastConnectedAt.hour % 12 == 0
        ? 12
        : lastConnectedAt.hour % 12;
    final minute = lastConnectedAt.minute.toString().padLeft(2, '0');
    final suffix = lastConnectedAt.hour >= 12 ? 'PM' : 'AM';

    return '$year-$month-$day ${hour.toString().padLeft(2, '0')}:$minute $suffix';
  }

  static IconData _sensorIconFor(DeviceDemoScenario scenario) {
    switch (scenario) {
      case DeviceDemoScenario.normal:
        return Icons.check_circle_outline;
      case DeviceDemoScenario.sensorError:
        return Icons.error_outline;
      case DeviceDemoScenario.sensorExpired:
        return Icons.warning_amber_rounded;
    }
  }
}

class _StatusBanner extends StatelessWidget {
  final SimulatedDeviceSnapshot device;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _StatusBanner({
    required this.device,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    final bannerColor = device.isConnected
        ? colorScheme.tertiaryContainer.withAlpha(102)
        : colorScheme.errorContainer;
    final iconColor = device.isConnected
        ? colorScheme.tertiary
        : colorScheme.error;
    final statusTone = device.isConnected
        ? AppStatusTone.success
        : AppStatusTone.error;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bannerColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: device.isConnected ? colorScheme.tertiary : colorScheme.error,
        ),
      ),
      child: Row(
        children: [
          Icon(
            device.isConnected
                ? Icons.bluetooth_connected
                : Icons.bluetooth_disabled,
            size: 28,
            color: iconColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Connection Status',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                AppStatusIndicator(
                  label: device.connectionStatus,
                  icon: device.isConnected
                      ? Icons.bluetooth_connected
                      : Icons.bluetooth_disabled,
                  tone: statusTone,
                ),
                const SizedBox(height: 6),
                Text(
                  device.startBlockMessage ??
                      'Device and sensor are ready for a new breath test.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  final String message;
  final IconData icon;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _NoticeCard({
    required this.message,
    required this.icon,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: colorScheme.onSecondaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
