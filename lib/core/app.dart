import 'package:flutter/material.dart';
import 'package:load_api/core/routes/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: true,
      title: 'Load API',
      routerConfig: appRouter,
    );
  }
}