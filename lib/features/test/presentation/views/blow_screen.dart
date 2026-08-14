import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class BlowScreen extends StatefulWidget {
  const BlowScreen({super.key});

  @override
  State<BlowScreen> createState() => _BlowScreenState();
}

class _BlowScreenState extends State<BlowScreen> with TickerProviderStateMixin {
  late AnimationController _progressController;
  late Timer _autoTransitionTimer;
  bool _isAutoTransitioning = false;
  final int _blowDuration = 5; // 5 seconds simulated blow

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: Duration(seconds: _blowDuration),
      vsync: this,
    )..forward();

    // Auto-transition to ANALYZE after blow completes
    _autoTransitionTimer = Timer(
      Duration(seconds: _blowDuration + 1),
      _proceedToAnalyze,
    );
  }

  void _proceedToAnalyze() {
    if (_isAutoTransitioning || !mounted) return;
    _isAutoTransitioning = true;

    final breathSampleError = DemoModeState.instance.activeBreathSampleError;
    if (breathSampleError != null) {
      context.pushReplacement(
        AppRoutes.errorScenarioPath(breathSampleError.scenarioKey),
      );
      return;
    }

    context.push(AppRoutes.analyze);
  }

  void _handleContinue() {
    if (_isAutoTransitioning) return;
    _autoTransitionTimer.cancel();
    _proceedToAnalyze();
  }

  @override
  void dispose() {
    _autoTransitionTimer.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Please Blow'),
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
              Icon(Icons.air_rounded, size: 80, color: colorScheme.primary),
              const SizedBox(height: 32),

              // Title
              Text(
                'Please Blow',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                'Continue blowing until instructed.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
              const SizedBox(height: 32),

              // Animated progress indicator
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withAlpha(102),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Animated circular progress
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: Stack(
                        children: [
                          CircularProgressIndicator(
                            value: _progressController.value,
                            strokeWidth: 6,
                            valueColor: AlwaysStoppedAnimation(
                              colorScheme.primary,
                            ),
                          ),
                          Center(
                            child: Text(
                              '${(_progressController.value * 100).toInt()}%',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Simulated Analysis',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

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
                      'DEMO - SIMULATED breath sample',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // Continue button (manual override for presentation)
              TextButton(
                onPressed: _handleContinue,
                child: const Text('Continue Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
