import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/auth/demo_session_service.dart';
import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _handleLogout(BuildContext context) {
    DemoSessionService().logout();
    if (context.mounted) {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: Listenable.merge([
        DemoSettingsState.instance,
        DemoModeState.instance,
        SimulatedDeviceState.instance,
      ]),
      builder: (context, _) {
        final settings = DemoSettingsState.instance.settings;
        final device = SimulatedDeviceState.instance.device;
        final demoMode = DemoModeState.instance;

        return Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: colorScheme.onSecondaryContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DEMO / SIMULATED SETTINGS',
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'These controls update local showcase state only. No live device, backend, or notification service is contacted.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _SectionHeader(title: 'Profile'),
                _InfoTile(
                  leading: Icons.badge_outlined,
                  title: DemoData.userName,
                  subtitle:
                      '${DemoData.role} • ${DemoData.organization} • ${DemoData.applicationMode}',
                ),
                const SizedBox(height: 16),
                _SectionHeader(title: 'Device Settings'),
                _ActionTile(
                  leading: Icons.memory_outlined,
                  title: 'Device Settings',
                  subtitle:
                      '${device.deviceId} • ${device.connectionStatus} • ${device.sensorStatus}',
                  onTap: () => context.go(AppRoutes.device),
                ),
                _InfoTile(
                  leading: device.isConnected
                      ? Icons.bluetooth_connected
                      : Icons.bluetooth_disabled,
                  title: 'Simulated Bluetooth Status',
                  subtitle: device.bluetoothStatusText,
                ),
                const SizedBox(height: 16),
                _SectionHeader(title: 'Notification Settings'),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.testResultNotificationsEnabled,
                  onChanged: DemoSettingsState
                      .instance
                      .setTestResultNotificationsEnabled,
                  title: const Text('Test Result Notifications'),
                  subtitle: const Text(
                    'Show local demo alerts when a simulated result is ready.',
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.deviceStatusNotificationsEnabled,
                  onChanged: DemoSettingsState
                      .instance
                      .setDeviceStatusNotificationsEnabled,
                  title: const Text('Device Status Notifications'),
                  subtitle: const Text(
                    'Show local demo alerts for simulated connection and sensor changes.',
                  ),
                ),
                const SizedBox(height: 16),
                _SectionHeader(title: 'Application'),
                _ActionTile(
                  leading: Icons.science_outlined,
                  title: 'Demo Mode',
                  subtitle: demoMode.isActive
                      ? 'Active scenario: ${demoMode.scenario.label}'
                      : 'Default scenario: ${demoMode.scenario.label}',
                  onTap: () => context.push(AppRoutes.demoMode),
                ),
                _AboutCard(
                  applicationName: DemoData.applicationName,
                  buildLabel: DemoData.demonstrationBuildLabel,
                  version: DemoData.applicationVersion,
                  statement: DemoData.noLiveDeviceStatement,
                ),
                const SizedBox(height: 16),
                _SectionHeader(title: 'Session'),
                _ActionTile(
                  leading: Icons.logout,
                  title: 'Logout',
                  subtitle:
                      'Clear the local demo session and return to the login screen.',
                  onTap: () => _handleLogout(context),
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => context.go(AppRoutes.home),
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Return Home'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(leading),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData leading;
  final String title;
  final String subtitle;

  const _InfoTile({
    required this.leading,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(leading),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class _AboutCard extends StatelessWidget {
  final String applicationName;
  final String buildLabel;
  final String version;
  final String statement;

  const _AboutCard({
    required this.applicationName,
    required this.buildLabel,
    required this.version,
    required this.statement,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Application',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _AboutRow(label: 'Application', value: applicationName),
          _AboutRow(label: 'Build', value: buildLabel),
          _AboutRow(label: 'Version', value: version),
          const SizedBox(height: 12),
          Text(
            statement,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.outline,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final String label;
  final String value;

  const _AboutRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.outline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
