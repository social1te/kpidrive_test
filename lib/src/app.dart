import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/config/styles/themes.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/dashboard_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      home: DashboardScreen(),
    );
  }
}
