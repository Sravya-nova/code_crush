import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';

/// The entry point of the application.
/// [WidgetsFlutterBinding.ensureInitialized] is called to ensure that 
/// the Flutter framework is ready before any async operations start.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Wrap the app in a ProviderScope to enable Riverpod state management
  runApp(
    const ProviderScope(
      child: CodeCrushApp(),
    ),
  );
}
