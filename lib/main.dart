import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'layout/app_layout.dart';

void main() {
  runApp(const MinEnergiaDashApp());
}

class MinEnergiaDashApp extends StatelessWidget {
  const MinEnergiaDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MinEnergía Dashboard',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const AppLayout(),
    );
  }
}
