import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import Riverpod
import 'dart:async';
import 'package:vrone_realtor/features/auth/presentation/login_screen.dart';

void main() {
  runApp(
    // Wrap the entire app in a ProviderScope
    const ProviderScope(
      child: VroneRealtorApp(),
    ),
  );
}

class VroneRealtorApp extends StatelessWidget {
  const VroneRealtorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VRone Realtor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      // Simulate a 3-second splash screen
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset('assets/images/VronLoading.jpg')),
    );
  }
}
