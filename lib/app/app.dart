import 'package:flutter/material.dart';

import '../features/common/demo_mode_overlay.dart';
import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TANITA Alcohol Detection & Monitoring System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
      builder: (context, child) {
        return DemoModeOverlay(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
