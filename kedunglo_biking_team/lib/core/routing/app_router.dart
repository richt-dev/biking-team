import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/activities/presentation/feed_screen.dart';
import '../../features/activities/presentation/activity_detail_screen.dart';
import '../../features/home/presentation/home_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeShell(),
        routes: [
          GoRoute(
            path: 'activities/:id',
            name: 'activity_detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return ActivityDetailScreen(activityId: id);
            },
          ),
        ],
      ),
    ],
  );
});
