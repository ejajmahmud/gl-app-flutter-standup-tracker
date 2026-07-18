import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/standup/screens/add_standup_screen.dart';
import '../../features/standup/screens/standup_list_screen.dart';

/// Application route configuration.
final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'standupList',
      builder: (BuildContext context, GoRouterState state) {
        return const StandupListScreen();
      },
    ),
    GoRoute(
      path: '/add',
      name: 'addStandup',
      builder: (BuildContext context, GoRouterState state) {
        return const AddStandupScreen();
      },
    ),
  ],
);
