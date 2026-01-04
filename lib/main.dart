import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/customer_provider.dart';
import 'providers/financial_provider.dart';
import 'providers/product_provider.dart';
import 'screens/auth/onboarding_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
        ChangeNotifierProvider(create: (_) => FinancialProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const EcoPoinApp(),
    ),
  );
}

class EcoPoinApp extends StatelessWidget {
  const EcoPoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoPoin',
      debugShowCheckedModeBanner: false,
      theme: appTheme, // Menggunakan tema dari config/app_theme.dart
      home: const OnboardingScreen(), // Memulai dari layar Login
      
    );
  }
}