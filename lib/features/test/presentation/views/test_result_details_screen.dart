import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class TestResultDetailsScreen extends StatelessWidget {
  final String? testId;

  const TestResultDetailsScreen({super.key, this.testId});

  _ResolvedTestDetails? _resolveTestDetails() {
    if (testId == null) {
      final activeTest = TestState.activeTest;
      if (activeTest == null) {
        return null;
      }
      return _ResolvedTestDetails.fromActiveTest(activeTest);
    }

    final historyRecord = DemoData.historyRecordById(testId!);
    if (historyRecord != null) {
      return _ResolvedTestDetails.fromHistoryRecord(historyRecord);
    }

    final activeTest = TestState.activeTest;
    if (activeTest?.testId == testId) {
      return _ResolvedTestDetails.fromActiveTest(activeTest!);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final details = _resolveTestDetails();

    if (details == null) {
      return _buildNotFoundScreen(context, colorScheme, textTheme);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Result Details'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSectionCard(
                  title: 'Test Information',
                  child: Column(
                    children: [
                      AppInfoRow(
                        label: 'Test ID',
                        value: details.testId,
                        monospace: true,
                      ),
                      AppInfoRow(
                        label: 'Reference',
                        value: details.referenceNumber,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                AppResultSummaryCard(
                  reading: '${details.alcoholReading.toStringAsFixed(2)} mg/L',
                  statusLabel: details.resultStatus,
                  statusIcon:
                      details.resultStatus == TestResultStatus.alcoholDetected
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_outline,
                  statusTone:
                      details.resultStatus == TestResultStatus.alcoholDetected
                      ? AppStatusTone.error
                      : AppStatusTone.success,
                ),
                const SizedBox(height: 20),
                AppSectionCard(
                  title: 'Test Details',
                  child: Column(
                    children: [
                      AppInfoRow(
                        label: 'Date',
                        value: _formatDate(details.dateTime),
                      ),
                      AppInfoRow(
                        label: 'Time',
                        value: _formatDetailTime(details.dateTime),
                      ),
                      AppInfoRow(label: 'Officer', value: details.officer),
                      AppInfoRow(
                        label: 'Device ID',
                        value: details.deviceId,
                        monospace: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                AppSectionCard(
                  title: 'Device Status',
                  child: Column(
                    children: [
                      AppInfoRow(
                        label: 'Sensor Status',
                        value: details.sensorStatus,
                        leadingIcon: Icons.sensors,
                      ),
                      AppInfoRow(
                        label: 'Cleaning Status',
                        value: details.cleaningStatus,
                        leadingIcon: Icons.cleaning_services_outlined,
                      ),
                    ],
                  ),
                ),
                if (details.hasFineDetails) ...[
                  const SizedBox(height: 20),
                  AppSectionCard(
                    title: 'Fine Payment',
                    child: Column(
                      children: [
                        AppInfoRow(
                          label: 'Fine Amount',
                          value: DemoData.formatFineAmount(details.fineAmount!),
                        ),
                        AppInfoRow(
                          label: 'Payment Status',
                          value: details.paymentStatus!,
                          leadingIcon: Icons.payments_outlined,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                AppDemoBanner(
                  label: details.isFromHistory
                      ? 'DEMO - SIMULATED archived test result'
                      : 'DEMO - SIMULATED active test result',
                ),
                const SizedBox(height: 28),
                if (details.isFromHistory) ...[
                  ElevatedButton.icon(
                    onPressed: () => context.pop(),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Back to Test History'),
                  ),
                  const SizedBox(height: 12),
                ],
                ElevatedButton.icon(
                  onPressed: () {
                    TestState.clearActiveTest();
                    context.go(AppRoutes.deviceReady);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('Start New Test'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    if (!details.isFromHistory) {
                      TestState.clearActiveTest();
                    }
                    context.go(AppRoutes.home);
                  },
                  child: const Text('Return Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Scaffold _buildNotFoundScreen(
    BuildContext context,
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Result'), centerTitle: true),
      body: SafeArea(
        child: AppEmptyState(
          icon: Icons.error_outline,
          title: 'Result Not Found',
          message: 'The test result you are looking for could not be found.',
          primaryLabel: 'Return to History',
          onPrimaryPressed: () => context.go(AppRoutes.testHistory),
          primaryIcon: Icons.arrow_back,
          secondaryLabel: 'Return Home',
          onSecondaryPressed: () => context.go(AppRoutes.home),
          secondaryIcon: Icons.home_outlined,
        ),
      ),
    );
  }

  static String _formatDate(DateTime value) {
    final month = _monthNames[value.month - 1];
    return '$month ${value.day}, ${value.year}';
  }

  static String _formatDetailTime(DateTime value) {
    final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
    final minute = value.minute.toString().padLeft(2, '0');
    final second = value.second.toString().padLeft(2, '0');
    final suffix = value.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:$minute:$second $suffix';
  }

  static const List<String> _monthNames = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
}

class _ResolvedTestDetails {
  final String testId;
  final String referenceNumber;
  final DateTime dateTime;
  final String officer;
  final String deviceId;
  final double alcoholReading;
  final String resultStatus;
  final String sensorStatus;
  final String cleaningStatus;
  final int? fineAmount;
  final String? paymentStatus;
  final bool isFromHistory;

  const _ResolvedTestDetails({
    required this.testId,
    required this.referenceNumber,
    required this.dateTime,
    required this.officer,
    required this.deviceId,
    required this.alcoholReading,
    required this.resultStatus,
    required this.sensorStatus,
    required this.cleaningStatus,
    required this.fineAmount,
    required this.paymentStatus,
    required this.isFromHistory,
  });

  bool get hasFineDetails => fineAmount != null && paymentStatus != null;

  factory _ResolvedTestDetails.fromActiveTest(ActiveTest activeTest) {
    return _ResolvedTestDetails(
      testId: activeTest.testId,
      referenceNumber: activeTest.referenceNumber,
      dateTime: activeTest.startTime,
      officer: DemoData.officerName,
      deviceId: DemoData.deviceId,
      alcoholReading: activeTest.scenario.reading,
      resultStatus: activeTest.scenario.status,
      sensorStatus: DemoData.sensorStatusDemo,
      cleaningStatus: DemoData.cleaningStatusComplete,
      fineAmount: activeTest.scenario.fineAmount,
      paymentStatus: activeTest.scenario.paymentStatus,
      isFromHistory: false,
    );
  }

  factory _ResolvedTestDetails.fromHistoryRecord(TestHistoryRecord record) {
    return _ResolvedTestDetails(
      testId: record.testId,
      referenceNumber: record.referenceNumber,
      dateTime: record.dateTime,
      officer: record.officerName,
      deviceId: record.deviceId,
      alcoholReading: record.alcoholReading,
      resultStatus: record.resultStatus,
      sensorStatus: record.sensorStatus,
      cleaningStatus: record.cleaningStatus,
      fineAmount: record.fineAmount,
      paymentStatus: record.paymentStatus,
      isFromHistory: true,
    );
  }
}
