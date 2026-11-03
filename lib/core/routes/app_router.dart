import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:load_api/core/config/app_routes.dart';
import 'package:load_api/feature/detail/model/api/detail_api.dart';
import 'package:load_api/feature/detail/view/detail_screen.dart';
import 'package:load_api/feature/detail/viewmodel/bloc/detail_bloc.dart';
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
      path: '/${AppRoutes.detail}',
      name: AppRoutes.detail,
      builder: (_, state) {
        final movieId = state.extra as String;

        return BlocProvider<DetailBloc>(
          // key: ValueKey(movieId) // useful when navigate to the same page with different movie. force to recreate the provider and screen, triggering initState again. 
          create: (_) => DetailBloc(api: DetailApi()),
          child: DetailScreen(movieId: movieId),
        );
      },
    ),
  ],
);
