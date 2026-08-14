import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class DeviceConnectionProgressScreen extends StatefulWidget {
  const DeviceConnectionProgressScreen({super.key});

  @override
  State<DeviceConnectionProgressScreen> createState() =>
      _DeviceConnectionProgressScreenState();
}

class _DeviceConnectionProgressScreenState
    extends State<DeviceConnectionProgressScreen> {
  late Timer _connectionTimer;
  bool _isCancelled = false;

  @override
  void initState() {
    super.initState();
    _startConnection();
  }

  void _startConnection() {
    // Simulate connection delay (2.5 seconds)
    _connectionTimer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted || _isCancelled) return;

      if (DemoModeState.instance.shouldFailConnection) {
        context.pushReplacement(
          AppRoutes.errorScenarioPath(
            DemoErrorScenario.bluetoothConnectionFailed.scenarioKey,
          ),
        );
        return;
      }

      // Update shared device state
      DeviceConnectionState.connect();

      // Navigate to connected screen
      context.pushReplacement(AppRoutes.deviceConnected);
    });
  }

  void _handleCancel() {
    _isCancelled = true;
    _connectionTimer.cancel();
    if (mounted && context.mounted) {
      context.pop();
    }
  }

  @override
  void dispose() {
    _connectionTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connecting…'),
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
                Icons.bluetooth_searching,
                size: 80,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 32),

              // Title
              Text(
                'Connecting to ${DemoData.deviceName}…',
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Subtitle with device ID
              Text(
                'Device: ${DemoData.deviceId}',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
              const SizedBox(height: 32),

              // Progress indicator
              Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                    valueColor: AlwaysStoppedAnimation(colorScheme.primary),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Status message
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'DEMO - SIMULATED connection in progress',
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),

              // Cancel button
              OutlinedButton(
                onPressed: _handleCancel,
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
