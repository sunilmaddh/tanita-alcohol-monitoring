import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge([
        SimulatedDeviceState.instance,
        TestState.listenable,
      ]),
      builder: (context, _) {
        final device = SimulatedDeviceState.instance.device;
        final lastRecord = DemoData.history.isEmpty
            ? null
            : DemoData.history.first;
        final recentRecords = DemoData.history.take(3).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Breath Alcohol Monitoring'),
            centerTitle: true,
            elevation: 0,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: colorScheme.primary.withAlpha(51),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome, ${DemoData.officerName}',
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DemoData.department,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.outline,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'DEMONSTRATION APPLICATION',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppSectionCard(
                      title: 'Device Connection Summary',
                      child: Column(
                        children: [
                          AppInfoRow(
                            label: 'Connection Status',
                            value: device.connectionStatus,
                            leadingIcon: device.isConnected
                                ? Icons.bluetooth_connected
                                : Icons.bluetooth_disabled,
                          ),
                          AppInfoRow(
                            label: 'Sensor Status',
                            value: device.sensorStatus,
                            leadingIcon: Icons.sensors,
                          ),
                          AppInfoRow(
                            label: 'Battery',
                            value: '${device.batteryLevel}%',
                            leadingIcon: Icons.battery_std,
                          ),
                          if (device.startBlockMessage != null)
                            _InlineNote(
                              message: device.startBlockMessage!,
                              colorScheme: colorScheme,
                              textTheme: textTheme,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => _handlePrimaryAction(context, device),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: colorScheme.primary,
                      ),
                      icon: Icon(
                        _primaryActionIcon(device),
                        color: Colors.white,
                      ),
                      label: Text(
                        _primaryActionLabel(device),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppSectionCard(
                      title: "Today's Summary",
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: AppMetricTile(
                                  icon: Icons.assignment_turned_in_outlined,
                                  value: DemoData.todaysTestCount
                                      .toString()
                                      .padLeft(2, '0'),
                                  label: 'Tests Today',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: AppMetricTile(
                                  icon: Icons.equalizer,
                                  value:
                                      '${DemoData.lastResultValue} ${DemoData.lastResultUnit}',
                                  label: 'Last Reading',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          AppInfoRow(
                            label: 'Last Result Status',
                            value: DemoData.lastResultStatus,
                          ),
                          AppInfoRow(
                            label: 'Last Test ID',
                            value: lastRecord?.testId ?? 'No tests recorded',
                            monospace: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppSectionCard(
                      title: 'Recent Test History',
                      child: Column(
                        children: [
                          for (
                            var index = 0;
                            index < recentRecords.length;
                            index++
                          ) ...[
                            _RecentHistoryEntry(
                              record: recentRecords[index],
                              colorScheme: colorScheme,
                              textTheme: textTheme,
                            ),
                            if (index < recentRecords.length - 1)
                              Divider(
                                color: colorScheme.outlineVariant,
                                height: 24,
                              ),
                          ],
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: () =>
                                  context.go(AppRoutes.testHistory),
                              icon: const Icon(Icons.history),
                              label: const Text('Open Full Test History'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppSectionCard(
                      title: 'Operational Summary',
                      child: Column(
                        children: [
                          AppInfoRow(
                            label: 'Officer',
                            value: DemoData.userName,
                          ),
                          AppInfoRow(
                            label: 'Organization',
                            value: DemoData.organization,
                          ),
                          AppInfoRow(
                            label: 'Application Mode',
                            value: DemoData.applicationMode,
                            leadingIcon: Icons.verified_user_outlined,
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Use the bottom navigation to open the full Device, Test History, and Profile sections.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.outline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handlePrimaryAction(
    BuildContext context,
    SimulatedDeviceSnapshot device,
  ) {
    final blockingScenario = DemoModeState.instance.blockingScenarioForDevice(
      device,
    );
    if (blockingScenario != null) {
      context.push(AppRoutes.errorScenarioPath(blockingScenario.scenarioKey));
      return;
    }

    if (device.canStartBreathTest) {
      context.push(AppRoutes.deviceReady);
      return;
    }

    if (!device.isConnected) {
      context.push(AppRoutes.deviceDiscovery);
      return;
    }

    if (device.canRetrySensor || device.needsSensorReplacement) {
      context.go(AppRoutes.device);
      return;
    }
  }

  String _primaryActionLabel(SimulatedDeviceSnapshot device) {
    if (device.canStartBreathTest) {
      return 'Start Breath Test';
    }
    if (!device.isConnected) {
      return 'Connect Device to Start';
    }
    if (device.canRetrySensor) {
      return 'Resolve Sensor Issue';
    }
    return 'View Sensor Status';
  }

  IconData _primaryActionIcon(SimulatedDeviceSnapshot device) {
    if (device.canStartBreathTest) {
      return Icons.play_arrow_rounded;
    }
    if (!device.isConnected) {
      return Icons.bluetooth_searching;
    }
    if (device.canRetrySensor) {
      return Icons.refresh;
    }
    return Icons.warning_amber_rounded;
  }
}

class _RecentHistoryEntry extends StatelessWidget {
  final TestHistoryRecord record;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _RecentHistoryEntry({
    required this.record,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () =>
            context.push(AppRoutes.testResultDetailsPath(record.testId)),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatDateTime(record.dateTime),
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${record.alcoholReading.toStringAsFixed(2)} mg/L',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Result Status',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AppStatusIndicator(
                      label: record.resultStatus,
                      icon:
                          record.resultStatus ==
                              TestResultStatus.alcoholDetected
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_outline,
                      tone:
                          record.resultStatus ==
                              TestResultStatus.alcoholDetected
                          ? AppStatusTone.error
                          : AppStatusTone.success,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatDateTime(DateTime value) {
    final year = value.year.toString().padLeft(4, '0');
    final month = value.month.toString().padLeft(2, '0');
    final day = value.day.toString().padLeft(2, '0');
    final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
    final minute = value.minute.toString().padLeft(2, '0');
    final suffix = value.hour >= 12 ? 'PM' : 'AM';

    return '$year-$month-$day ${hour.toString().padLeft(2, '0')}:$minute $suffix';
  }
}

class _InlineNote extends StatelessWidget {
  final String message;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _InlineNote({
    required this.message,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: 16,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
