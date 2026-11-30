import 'package:go_router/go_router.dart';

import '../features/dashboard/presentation/screens/dashboard_screen.dart';

/// Centralized route path constants to avoid raw string literals.
class AppRouters {
  AppRouters._();
  static const String dashboard = '/';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRouters.dashboard,
  routes: [
    GoRoute(
      path: AppRouters.dashboard,
      name: 'dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
  ],
);
