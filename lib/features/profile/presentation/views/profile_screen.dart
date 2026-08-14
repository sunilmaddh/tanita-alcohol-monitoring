import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/auth/demo_session_service.dart';
import '../../../../core/mock/demo_data.dart';
import '../../../../core/router/app_routes.dart';
import '../../../common/widgets/app_ui_components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
    final activeUserId = DemoSessionService().currentUserId ?? DemoData.userId;

    return AnimatedBuilder(
      animation: Listenable.merge([
        DemoSettingsState.instance,
        DemoModeState.instance,
        SimulatedDeviceState.instance,
      ]),
      builder: (context, _) {
        final settings = DemoSettingsState.instance.settings;
        final demoMode = DemoModeState.instance;
        final device = SimulatedDeviceState.instance.device;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Profile'),
            actions: [
              IconButton(
                onPressed: () => context.push(AppRoutes.settings),
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Open Settings',
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withAlpha(20),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: colorScheme.primary.withAlpha(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: colorScheme.primary,
                        child: const Icon(
                          Icons.person,
                          size: 34,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        DemoData.userName,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        activeUserId,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.outline,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'APPLICATION MODE: ${DemoData.applicationMode.toUpperCase()}',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                AppSectionCard(
                  title: 'Profile Information',
                  child: Column(
                    children: [
                      AppInfoRow(label: 'User Name', value: DemoData.userName),
                      AppInfoRow(
                        label: 'User ID',
                        value: activeUserId,
                        monospace: true,
                      ),
                      AppInfoRow(
                        label: 'Organization',
                        value: DemoData.organization,
                      ),
                      AppInfoRow(label: 'Role', value: DemoData.role),
                      AppInfoRow(
                        label: 'Application Mode',
                        value: DemoData.applicationMode,
                        leadingIcon: Icons.verified_user_outlined,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AppSectionCard(
                  title: 'Settings and Access',
                  child: Column(
                    children: [
                      _ActionRow(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        subtitle:
                            'Open notification controls, about information, and device options.',
                        onTap: () => context.push(AppRoutes.settings),
                      ),
                      _ActionRow(
                        icon: Icons.science_outlined,
                        title: 'Demo Mode',
                        subtitle: demoMode.isActive
                            ? 'Active scenario: ${demoMode.scenario.label}'
                            : 'Default scenario: ${demoMode.scenario.label}',
                        onTap: () => context.push(AppRoutes.demoMode),
                      ),
                      _ActionRow(
                        icon: Icons.notifications_active_outlined,
                        title: 'Notification Settings',
                        subtitle:
                            'Result alerts: ${settings.testResultNotificationsEnabled ? 'On' : 'Off'} • Device alerts: ${settings.deviceStatusNotificationsEnabled ? 'On' : 'Off'}',
                        onTap: () => context.push(AppRoutes.settings),
                      ),
                      _ActionRow(
                        icon: Icons.memory_outlined,
                        title: 'Device Settings',
                        subtitle:
                            '${device.deviceId} • ${device.connectionStatus} • ${device.sensorStatus}',
                        onTap: () => context.go(AppRoutes.device),
                      ),
                      _ActionRow(
                        icon: Icons.info_outline,
                        title: 'About Application',
                        subtitle:
                            '${DemoData.applicationName} • ${DemoData.demonstrationBuildLabel}',
                        onTap: () => context.push(AppRoutes.settings),
                      ),
                      _ActionRow(
                        icon: Icons.logout,
                        title: 'Logout',
                        subtitle:
                            'Clear the local demo session and return to the login screen.',
                        onTap: () => _handleLogout(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AppSectionCard(
                  title: 'Session',
                  child: Text(
                    'This showcase profile uses local demonstration data only. No live device connection or production identity service is active in this build.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.outline,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withAlpha(90),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: colorScheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.outline,
                        height: 1.4,
                      ),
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
}
