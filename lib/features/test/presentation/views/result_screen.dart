import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final activeTest = TestState.activeTest;

    if (activeTest == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Test Result')),
        body: AppEmptyState(
          icon: Icons.fact_check_outlined,
          title: 'No Active Test',
          message:
              'There is no active demonstration test result to display right now.',
          primaryLabel: 'Return Home',
          onPrimaryPressed: () => context.go(AppRoutes.home),
          primaryIcon: Icons.home_outlined,
        ),
      );
    }

    final scenario = activeTest.scenario;
    final testDateTime = activeTest.startTime;
    final dateStr =
        '${testDateTime.year}-${testDateTime.month.toString().padLeft(2, '0')}-${testDateTime.day.toString().padLeft(2, '0')}';
    final timeStr =
        '${testDateTime.hour.toString().padLeft(2, '0')}:${testDateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('Test Result'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Result Icon
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer.withAlpha(102),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.fact_check_outlined,
                    size: 80,
                    color: colorScheme.tertiary,
                  ),
                ),
                const SizedBox(height: 32),

                // Title
                Text(
                  'Test Result',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                // Result Reading (Large)
                AppResultSummaryCard(
                  reading: '${scenario.reading.toStringAsFixed(2)} mg/L',
                  statusLabel: scenario.status,
                  statusIcon:
                      scenario.status == TestResultStatus.alcoholDetected
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_outline,
                  statusTone:
                      scenario.status == TestResultStatus.alcoholDetected
                      ? AppStatusTone.error
                      : AppStatusTone.success,
                ),
                const SizedBox(height: 20),

                // Test Details Card
                AppSectionCard(
                  title: 'Test Information',
                  child: Column(
                    children: [
                      AppInfoRow(
                        label: 'Test ID',
                        value: activeTest.testId,
                        monospace: true,
                      ),
                      AppInfoRow(label: 'Date', value: dateStr),
                      AppInfoRow(label: 'Time', value: timeStr),
                      AppInfoRow(
                        label: 'Device ID',
                        value: DemoData.deviceId,
                        monospace: true,
                      ),
                      const SizedBox(height: 12),
                      const AppDemoBanner(label: 'DEMO - SIMULATED result'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Continue to Cleaning button
                ElevatedButton(
                  onPressed: () => context.push(AppRoutes.clean),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Continue to Cleaning'),
                ),
                if (scenario.supportsFineCollection) ...[
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.push(AppRoutes.finePayment),
                    child: const Text('Collect Fine'),
                  ),
                ],
                const SizedBox(height: 12),

                // View Details button
                OutlinedButton(
                  onPressed: () => context.push(AppRoutes.testResultDetails),
                  child: const Text('View Full Details'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
