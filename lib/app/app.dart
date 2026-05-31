import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.getRoute,
    );
  }
}
