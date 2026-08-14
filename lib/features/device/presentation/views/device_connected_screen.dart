import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class DeviceConnectedScreen extends StatelessWidget {
  const DeviceConnectedScreen({super.key});

  void _handleDisconnect(BuildContext context) {
    DeviceConnectionState.disconnect();
    if (context.mounted) {
      context.go(AppRoutes.device);
    }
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
          appBar: AppBar(
            title: const Text('Device Connected'),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: colorScheme.tertiaryContainer.withAlpha(102),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.bluetooth_connected,
                        size: 80,
                        color: colorScheme.tertiary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Device Connected',
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      device.startBlockMessage ??
                          'Ready for breath testing with the current simulated sensor state.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Device Information',
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _DetailRow(
                            label: 'Device Name',
                            value: device.deviceName,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                          _DetailRow(
                            label: 'Device ID',
                            value: device.deviceId,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                          _DetailRow(
                            label: 'Connection Status',
                            value: device.connectionStatus,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                          _DetailRow(
                            label: 'Bluetooth Status',
                            value: device.bluetoothStatusText,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                          const SizedBox(height: 12),
                          Divider(color: colorScheme.outlineVariant),
                          const SizedBox(height: 12),
                          _DetailRow(
                            label: 'Sensor Status',
                            value: device.sensorStatus,
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.battery_std,
                                  value: '${device.batteryLevel}%',
                                  label: 'Battery',
                                  colorScheme: colorScheme,
                                  textTheme: textTheme,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.sensors,
                                  value: '${device.sensorLifePercentage}%',
                                  label: 'Sensor Life',
                                  colorScheme: colorScheme,
                                  textTheme: textTheme,
                                ),
                              ),
                            ],
                          ),
                          if (device.needsSensorReplacement) ...[
                            const SizedBox(height: 12),
                            Text(
                              'Sensor replacement is required before starting a new test.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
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
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (device.canStartBreathTest)
                      ElevatedButton.icon(
                        onPressed: () => context.push(AppRoutes.deviceReady),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Start Breath Test'),
                      )
                    else
                      ElevatedButton.icon(
                        onPressed: () => context.go(AppRoutes.device),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.info_outline),
                        label: const Text('View Device and Sensor'),
                      ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => context.go(AppRoutes.device),
                      icon: const Icon(Icons.memory_outlined),
                      label: const Text('View Device Details'),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonal(
                      onPressed: () => _handleDisconnect(context),
                      child: const Text('Disconnect Device'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _DetailRow({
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withAlpha(102),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, color: colorScheme.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelSmall?.copyWith(color: colorScheme.outline),
          ),
        ],
      ),
    );
  }
}
