import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: StandupTrackerApp()));
}

/// Root application widget for the Standup Tracker app.
class StandupTrackerApp extends StatelessWidget {
  const StandupTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Standup Tracker',
      theme: appTheme,
      routerConfig: router,
    );
  }
}
