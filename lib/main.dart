import 'package:flutter/material.dart';
import 'package:plantvision/screens/AdvicePage.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'screens/dashboard_page.dart';
import 'screens/diagnosis_page.dart';
import 'screens/profile_page.dart';

import 'screens/GuidePage.dart'; // Beddelna l-G hit f l-image mktouba kbiira


void main() {
  runApp(const PlantDocApp());
}

class PlantDocApp extends StatelessWidget {
  const PlantDocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlantDoc',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF9F8F3),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(), // Hiedna const hit katdir error
        '/register': (context) => RegisterPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/diagnosis': (context) => const DiagnosisPage(),
        '/profile': (context) => const ProfilePage(),
        '/guide': (context) => const GuidePage(),
        '/advice': (context) => const AdvicePage(),
      },
    );
  }
}