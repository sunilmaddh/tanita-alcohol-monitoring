import 'package:flutter/material.dart';

import '../../core/mock/demo_data.dart';
import 'widgets/app_ui_components.dart';

class DemoModeOverlay extends StatelessWidget {
  final Widget child;

  const DemoModeOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: DemoModeState.instance,
      builder: (context, _) {
        final isActive = DemoModeState.instance.isActive;

        return Stack(
          children: [
            child,
            if (isActive)
              Positioned(
                top: 0,
                left: 16,
                right: 16,
                child: SafeArea(
                  bottom: false,
                  child: IgnorePointer(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: kToolbarHeight + 8,
                          ),
                          child: Material(
                            elevation: 3,
                            color: Colors.transparent,
                            child: AppDemoBanner(
                              label:
                                  'DEMO MODE • ${DemoModeState.instance.scenario.label}',
                              icon: Icons.science_outlined,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
