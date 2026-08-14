import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class TestHistoryScreen extends StatefulWidget {
  const TestHistoryScreen({super.key});

  @override
  State<TestHistoryScreen> createState() => _TestHistoryScreenState();
}

class _TestHistoryScreenState extends State<TestHistoryScreen> {
  DateTimeRange? _selectedDateRange;
  String _selectedResultFilter = TestResultStatus.all;

  List<TestHistoryRecord> get _filteredRecords {
    final records = DemoData.history.where((record) {
      final matchesResult =
          _selectedResultFilter == TestResultStatus.all ||
          record.resultStatus == _selectedResultFilter;
      final matchesDate =
          _selectedDateRange == null ||
          !_isBeforeDate(record.dateTime, _selectedDateRange!.start) &&
              !_isAfterDate(record.dateTime, _selectedDateRange!.end);

      return matchesResult && matchesDate;
    }).toList()..sort((a, b) => b.dateTime.compareTo(a.dateTime));

    return records;
  }

  Map<DateTime, List<TestHistoryRecord>> get _groupedRecords {
    final grouped = <DateTime, List<TestHistoryRecord>>{};

    for (final record in _filteredRecords) {
      final dateKey = _dateOnly(record.dateTime);
      grouped.putIfAbsent(dateKey, () => <TestHistoryRecord>[]).add(record);
    }

    return grouped;
  }

  bool get _hasActiveFilters =>
      _selectedDateRange != null ||
      _selectedResultFilter != TestResultStatus.all;

  Future<void> _selectDateRange() async {
    final now = DateTime.now();
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
      initialDateRange: _selectedDateRange,
    );

    if (pickedRange == null) {
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _selectedDateRange = DateTimeRange(
        start: _dateOnly(pickedRange.start),
        end: _dateOnly(pickedRange.end),
      );
    });
  }

  void _clearFilters() {
    setState(() {
      _selectedDateRange = null;
      _selectedResultFilter = TestResultStatus.all;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return AnimatedBuilder(
      animation: TestState.listenable,
      builder: (context, _) {
        final groupedEntries = _groupedRecords.entries.toList()
          ..sort((a, b) => b.key.compareTo(a.key));

        return Scaffold(
          appBar: AppBar(title: const Text('Test History'), centerTitle: true),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: AppSectionCard(
                    title: 'Filter Records',
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _selectDateRange,
                          icon: const Icon(Icons.date_range_outlined),
                          label: Text(_dateRangeLabel),
                        ),
                        SizedBox(
                          width: 240,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedResultFilter,
                            decoration: const InputDecoration(
                              labelText: 'Result',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            items: TestResultStatus.filters
                                .map(
                                  (status) => DropdownMenuItem<String>(
                                    value: status,
                                    child: Text(status),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _selectedResultFilter = value;
                              });
                            },
                          ),
                        ),
                        if (_hasActiveFilters)
                          TextButton.icon(
                            onPressed: _clearFilters,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Clear Filters'),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: groupedEntries.isEmpty
                      ? _EmptyHistoryState(
                          colorScheme: colorScheme,
                          textTheme: textTheme,
                          hasActiveFilters: _hasActiveFilters,
                          onClearFilters: _clearFilters,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: groupedEntries.length,
                          itemBuilder: (context, index) {
                            final entry = groupedEntries[index];

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: _HistoryGroupSection(
                                title: _groupTitleForDate(entry.key),
                                records: entry.value,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String get _dateRangeLabel {
    if (_selectedDateRange == null) {
      return 'Select Date Range';
    }

    final start = _formatShortDate(_selectedDateRange!.start);
    final end = _formatShortDate(_selectedDateRange!.end);
    return '$start - $end';
  }

  String _groupTitleForDate(DateTime date) {
    final today = _dateOnly(DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));

    if (date == today) {
      return 'Today';
    }
    if (date == yesterday) {
      return 'Yesterday';
    }

    return _formatLongDate(date);
  }

  static DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }

  static bool _isBeforeDate(DateTime value, DateTime boundary) {
    return _dateOnly(value).isBefore(_dateOnly(boundary));
  }

  static bool _isAfterDate(DateTime value, DateTime boundary) {
    return _dateOnly(value).isAfter(_dateOnly(boundary));
  }

  static String _formatShortDate(DateTime value) {
    final month = _monthNames[value.month - 1].substring(0, 3);
    return '$month ${value.day}, ${value.year}';
  }

  static String _formatLongDate(DateTime value) {
    final month = _monthNames[value.month - 1];
    return '$month ${value.day}, ${value.year}';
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

class _HistoryGroupSection extends StatelessWidget {
  final String title;
  final List<TestHistoryRecord> records;

  const _HistoryGroupSection({required this.title, required this.records});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...records.map(
          (record) => Padding(
            key: ValueKey(record.testId),
            padding: const EdgeInsets.only(bottom: 12),
            child: _HistoryCard(
              record: record,
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
          ),
        ),
      ],
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final TestHistoryRecord record;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _HistoryCard({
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
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _formatTime(record.dateTime),
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  AppStatusIndicator(
                    label: record.resultStatus,
                    icon:
                        record.resultStatus == TestResultStatus.alcoholDetected
                        ? Icons.warning_amber_rounded
                        : Icons.check_circle_outline,
                    tone:
                        record.resultStatus == TestResultStatus.alcoholDetected
                        ? AppStatusTone.error
                        : AppStatusTone.success,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${record.alcoholReading.toStringAsFixed(2)} mg/L',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Officer: ${record.officerName}',
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
              if (record.fineAmount != null &&
                  record.paymentStatus != null) ...[
                const SizedBox(height: 10),
                Text(
                  'Fine: ${DemoData.formatFineAmount(record.fineAmount!)} • Payment: ${record.paymentStatus!}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Test ID: ${record.testId}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: colorScheme.outline),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatTime(DateTime value) {
    final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
    final minute = value.minute.toString().padLeft(2, '0');
    final suffix = value.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:$minute $suffix';
  }
}

class _EmptyHistoryState extends StatelessWidget {
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final bool hasActiveFilters;
  final VoidCallback onClearFilters;

  const _EmptyHistoryState({
    required this.colorScheme,
    required this.textTheme,
    required this.hasActiveFilters,
    required this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: Icons.history_toggle_off_outlined,
      title: hasActiveFilters ? 'No Matching Tests' : 'No Test Records',
      message: hasActiveFilters
          ? 'Try adjusting the selected date range or result filter.'
          : 'No breath tests have been recorded yet.',
      primaryLabel: hasActiveFilters ? 'Clear Filters' : 'Return Home',
      onPrimaryPressed: hasActiveFilters
          ? onClearFilters
          : () => context.go(AppRoutes.home),
      primaryIcon: hasActiveFilters ? Icons.refresh : Icons.home_outlined,
    );
  }
}
