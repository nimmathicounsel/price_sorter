import 'package:flutter/material.dart';

import 'screens/main_screen.dart';
import 'screens/about_screen.dart';

import 'routes/app_routes.dart';

void main() {
  runApp(const PriceSorterApp());
}

class PriceSorterApp extends StatelessWidget {

  const PriceSorterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'PriceSorter',

      initialRoute: AppRoutes.main,

      routes: {
        AppRoutes.main: (context) => const MainScreen(),
        AppRoutes.about: (context) => const AboutScreen(),
      },
    );
  }
}