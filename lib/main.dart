import 'package:flutter/material.dart';

void main() {
  runApp(const VroneRealtorApp());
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

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset('assets/images/VronLoading.jpg')),
    );
  }
}
