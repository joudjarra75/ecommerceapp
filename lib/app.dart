import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/route/app_route.dart';
import 'package:flutter_application_1/features/home/home_screen.dart';
import 'core/theme/app_theme.dart';

class ModestStoreApp extends StatelessWidget {
  const ModestStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modest Store',
      theme: AppTheme.light,
      home: const HomeScreen(),
      onGenerateRoute: (settings) => AppRoute.generteRoute(settings),
    );
  }
}
