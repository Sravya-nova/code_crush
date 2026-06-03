import 'package:flutter/material.dart';
import 'theme.dart';
import 'router.dart';

/// The root widget of the application.
/// It configures the global theme and routing.
class CodeCrushApp extends StatelessWidget {
  const CodeCrushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Code Crush',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
