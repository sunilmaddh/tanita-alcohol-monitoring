import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class CleanScreen extends StatefulWidget {
  const CleanScreen({super.key});

  @override
  State<CleanScreen> createState() => _CleanScreenState();
}

class _CleanScreenState extends State<CleanScreen> {
  late Timer _cleanupTimer;
  int _countdown = 5;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _startCleanupCycle();
  }

  void _startCleanupCycle() {
    _cleanupTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      setState(() {
        _countdown--;
      });

      if (_countdown <= 0) {
        _cleanupTimer.cancel();
        _proceedToComplete();
      }
    });
  }

  void _proceedToComplete() {
    if (_isNavigating || !mounted) return;
    _isNavigating = true;
    TestState.persistActiveTestToHistory();
    context.pushReplacement(AppRoutes.testComplete);
  }

  void _handleManualContinue() {
    if (_isNavigating) return;
    _cleanupTimer.cancel();
    _proceedToComplete();
  }

  @override
  void dispose() {
    _cleanupTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cleaning Device'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Icon
              Icon(
                Icons.cleaning_services_outlined,
                size: 80,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 32),

              // Title
              Text(
                'Cleaning Device',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                'Please wait while the device completes the cleaning cycle.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
              const SizedBox(height: 32),

              // Countdown display
              Container(
                padding: const EdgeInsets.symmetric(vertical: 32),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withAlpha(102),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Text(
                  _countdown.toString(),
                  textAlign: TextAlign.center,
                  style: textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // DEMO indicator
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
                      'DEMO - SIMULATED cleaning cycle',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // Continue button (manual override)
              TextButton(
                onPressed: _handleManualContinue,
                child: const Text('Continue Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
