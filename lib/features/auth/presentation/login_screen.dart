import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (for visual reference)
          Positioned.fill(
            child: Image.asset(
              'assets/images/Vron_hero.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Actual UI elements will be built on top of this.
          // For now, a placeholder text.
          Center(
            child: Text(
              'Login Screen UI (Building in Progress)',
              key: const Key('login_screen_placeholder_text'), // Added key
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
