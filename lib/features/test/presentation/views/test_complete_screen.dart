import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class TestCompleteScreen extends StatelessWidget {
  const TestCompleteScreen({super.key});

  void _handleViewDetails(BuildContext context) {
    context.push(AppRoutes.testResultDetails);
  }

  void _handleStartNewTest(BuildContext context) {
    TestState.clearActiveTest();
    context.go(AppRoutes.deviceReady);
  }

  void _handleReturnHome(BuildContext context) {
    TestState.clearActiveTest();
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final activeTest = TestState.activeTest;

    if (activeTest == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Test Complete')),
        body: Center(
          child: Text('No test data available', style: textTheme.bodyMedium),
        ),
      );
    }

    final scenario = activeTest.scenario;

    return Scaffold(
      appBar: AppBar(title: const Text('Test Complete'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Success Icon
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer.withAlpha(102),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.check_circle_outline_rounded,
                    size: 80,
                    color: colorScheme.tertiary,
                  ),
                ),
                const SizedBox(height: 32),

                // Title
                Text(
                  'Test Complete',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Subtitle
                Text(
                  'The simulated test sequence has completed successfully.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 28),

                // Test Summary Card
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
                        'Test Summary',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _SummaryRow(
                        label: 'Test ID',
                        value: activeTest.testId,
                        colorScheme: colorScheme,
                        textTheme: textTheme,
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Result',
                        value:
                            '${scenario.reading.toStringAsFixed(2)} mg/L - ${scenario.status}',
                        colorScheme: colorScheme,
                        textTheme: textTheme,
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Cleaning Status',
                        value: 'Complete',
                        colorScheme: colorScheme,
                        textTheme: textTheme,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 12,
                              color: colorScheme.onSecondaryContainer,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'DEMO - SIMULATED test',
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
                const SizedBox(height: 28),

                // View Result Details button
                ElevatedButton.icon(
                  onPressed: () => _handleViewDetails(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.info_outline),
                  label: const Text('View Result Details'),
                ),
                const SizedBox(height: 12),

                // Start New Test button
                FilledButton.tonal(
                  onPressed: () => _handleStartNewTest(context),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Start New Test'),
                ),
                const SizedBox(height: 12),

                // Return Home button
                OutlinedButton(
                  onPressed: () => _handleReturnHome(context),
                  child: const Text('Return Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
