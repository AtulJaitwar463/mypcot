import 'package:flutter/material.dart';
import 'package:mypcot_app/app/app_themes.dart';

import 'package:mypcot_app/core/widgets/navigation.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const NavigationPage(),
    );
  }
}