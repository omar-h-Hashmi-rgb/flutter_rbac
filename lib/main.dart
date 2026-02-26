import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'rbac/app_theme.dart';
import 'rbac/smart_screen.dart';

void main() {
  // Wrap the entire app in a ProviderScope to initialize Riverpod state management.
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter RBAC App',
      debugShowCheckedModeBanner: false,
      // Apply the highly polished global theme
      theme: AppTheme.lightTheme,
      // Set the home screen to our SmartScreen component
      home: const SmartScreen(),
    );
  }
}
