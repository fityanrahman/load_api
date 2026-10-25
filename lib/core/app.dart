import 'package:flutter/material.dart';
import 'package:load_api/feature/home/view/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      title: 'Load API',
      home: const HomeScreen(),
    );
  }
}