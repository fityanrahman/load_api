import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:load_api/core/config/app_routes.dart';
import 'package:load_api/feature/detail/view/detail_screen.dart';
import 'package:load_api/feature/home/view/home_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  observers: [],
  navigatorKey: rootNavigatorKey,
  initialLocation: '/${AppRoutes.home}',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/${AppRoutes.home}',
      name: AppRoutes.home,
      builder: (_, _) => const HomeScreen(),
    ),
    GoRoute(
      path: '/${AppRoutes.detail}/:movieId',
      name: AppRoutes.detail,
      builder: (_, state) {
        final movieId = state.pathParameters['movieId'];

       return DetailScreen(movieId: movieId!,);
      },
    ),
  ],
);
