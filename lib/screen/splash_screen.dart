import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isNarrow = size.width / size.height < 0.7;

    return Scaffold(
      backgroundColor: const Color(0xFFFEFBF3),
      body: SizedBox.expand(
        child: Image.asset(
          'assets/branding/splash_screen.png',
          fit: isNarrow ? BoxFit.cover : BoxFit.contain,
        ),
      ),
    );
  }
}
