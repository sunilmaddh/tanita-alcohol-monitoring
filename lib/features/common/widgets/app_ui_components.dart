import 'package:flutter/material.dart';

enum AppStatusTone { neutral, info, success, warning, error }

class AppSectionCard extends StatelessWidget {
  final String? title;
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AppSectionCard({
    super.key,
    this.title,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }
}

class AppInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? leadingIcon;
  final bool monospace;
  final bool emphasizeValue;

  const AppInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.leadingIcon,
    this.monospace = false,
    this.emphasizeValue = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final stackVertically = width < 360 || textScale > 1.2;

    final labelText = Text(
      label,
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.outline,
        fontWeight: FontWeight.w600,
      ),
    );

    final valueText = Text(
      value,
      textAlign: stackVertically ? TextAlign.start : TextAlign.end,
      style: (emphasizeValue ? textTheme.bodyLarge : textTheme.bodyMedium)
          ?.copyWith(
            fontWeight: FontWeight.w700,
            fontFamily: monospace ? 'monospace' : null,
          ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Semantics(
        label: '$label: $value',
        child: stackVertically
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leadingIcon != null) ...[
                        Icon(leadingIcon, size: 18, color: colorScheme.primary),
                        const SizedBox(width: 8),
                      ],
                      Flexible(child: labelText),
                    ],
                  ),
                  const SizedBox(height: 6),
                  valueText,
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (leadingIcon != null) ...[
                    Icon(leadingIcon, size: 18, color: colorScheme.primary),
                    const SizedBox(width: 8),
                  ],
                  Expanded(child: labelText),
                  const SizedBox(width: 16),
                  Flexible(child: valueText),
                ],
              ),
      ),
    );
  }
}

class AppMetricTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const AppMetricTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '$label: $value',
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withAlpha(90),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: colorScheme.primary),
            const SizedBox(height: 10),
            Text(
              value,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppDemoBanner extends StatelessWidget {
  final String label;
  final String? message;
  final IconData icon;

  const AppDemoBanner({
    super.key,
    required this.label,
    this.message,
    this.icon = Icons.info_outline,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      container: true,
      label: message == null ? label : '$label. $message',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: message == null
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: colorScheme.onSecondaryContainer),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      message!,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppStatusIndicator extends StatelessWidget {
  final String label;
  final IconData icon;
  final AppStatusTone tone;

  const AppStatusIndicator({
    super.key,
    required this.label,
    required this.icon,
    this.tone = AppStatusTone.neutral,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final colors = _toneColors(colorScheme, tone);

    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: colors.foreground),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: colors.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _StatusColors _toneColors(ColorScheme colorScheme, AppStatusTone tone) {
    switch (tone) {
      case AppStatusTone.info:
        return _StatusColors(
          background: colorScheme.primaryContainer.withAlpha(120),
          foreground: colorScheme.primary,
          border: colorScheme.primary.withAlpha(70),
        );
      case AppStatusTone.success:
        return _StatusColors(
          background: colorScheme.tertiaryContainer.withAlpha(140),
          foreground: colorScheme.tertiary,
          border: colorScheme.tertiary.withAlpha(70),
        );
      case AppStatusTone.warning:
        return _StatusColors(
          background: colorScheme.secondaryContainer,
          foreground: colorScheme.onSecondaryContainer,
          border: colorScheme.outlineVariant,
        );
      case AppStatusTone.error:
        return _StatusColors(
          background: colorScheme.errorContainer,
          foreground: colorScheme.error,
          border: colorScheme.error.withAlpha(70),
        );
      case AppStatusTone.neutral:
        return _StatusColors(
          background: colorScheme.surfaceContainerHighest,
          foreground: colorScheme.onSurfaceVariant,
          border: colorScheme.outlineVariant,
        );
    }
  }
}

class AppResultSummaryCard extends StatelessWidget {
  final String reading;
  final String statusLabel;
  final AppStatusTone statusTone;
  final IconData statusIcon;

  const AppResultSummaryCard({
    super.key,
    required this.reading,
    required this.statusLabel,
    required this.statusTone,
    required this.statusIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: 'Reading $reading. Status $statusLabel',
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withAlpha(102),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Column(
          children: [
            Text(
              reading,
              textAlign: TextAlign.center,
              style: textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 14),
            AppStatusIndicator(
              label: statusLabel,
              icon: statusIcon,
              tone: statusTone,
            ),
          ],
        ),
      ),
    );
  }
}

class AppEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String primaryLabel;
  final VoidCallback onPrimaryPressed;
  final IconData primaryIcon;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryPressed;
  final IconData? secondaryIcon;

  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.primaryLabel,
    required this.onPrimaryPressed,
    required this.primaryIcon,
    this.secondaryLabel,
    this.onSecondaryPressed,
    this.secondaryIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: colorScheme.outline),
              const SizedBox(height: 24),
              Text(
                title,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.outline,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: onPrimaryPressed,
                icon: Icon(primaryIcon),
                label: Text(primaryLabel),
              ),
              if (secondaryLabel != null && onSecondaryPressed != null) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: onSecondaryPressed,
                  icon: Icon(secondaryIcon ?? Icons.arrow_back_outlined),
                  label: Text(secondaryLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusColors {
  final Color background;
  final Color foreground;
  final Color border;

  const _StatusColors({
    required this.background,
    required this.foreground,
    required this.border,
  });
}
