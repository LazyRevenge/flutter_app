import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/appointment/screens/appointment_screen.dart';
import '../features/calendar/screens/calendar_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/medcard/screens/diseases_placeholder_screen.dart';
import '../features/medcard/screens/medcard_screen.dart';
import '../features/medcard/screens/records_placeholder_screen.dart';
import '../features/medcard/screens/vaccinations_placeholder_screen.dart';
import '../features/splash/screens/splash_screen.dart';
import 'app.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: HomeScreen()),
        ),
        GoRoute(
          path: '/calendar',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: CalendarScreen()),
        ),
        GoRoute(
          path: '/medcard',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: MedcardScreen()),
          routes: [
            GoRoute(
              path: 'vaccinations',
              parentNavigatorKey: rootNavigatorKey,
              builder: (context, state) =>
                  const VaccinationsPlaceholderScreen(),
            ),
            GoRoute(
              path: 'diseases',
              parentNavigatorKey: rootNavigatorKey,
              builder: (context, state) => const DiseasesPlaceholderScreen(),
              routes: [
                GoRoute(
                  path: ':id',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return Scaffold(
                      appBar: AppBar(title: Text('Заболевание #$id')),
                      body: const Center(
                        child: Text('Детали заболевания - в разработке'),
                      ),
                    );
                  },
                ),
              ],
            ),
            GoRoute(
              path: 'records',
              parentNavigatorKey: rootNavigatorKey,
              builder: (context, state) => const RecordsPlaceholderScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/appointment',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: AppointmentScreen()),
        ),
      ],
    ),
  ],
);
