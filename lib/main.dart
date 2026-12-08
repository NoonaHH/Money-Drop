import 'package:flutter/material.dart';

import 'screen/auth_gate.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Money Drop',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          surface: const Color(0xFFF4F6F6),
          onSurface: Colors.black.withValues(alpha: 0.8),
          primary: Color(0xFF386641),
          secondary: Color(0xFF6A994E),
          tertiary: Color(0xFFF6BD60),
          outline: Colors.grey.shade400,
        ),
      ),
      home: const AuthGate(),
    );
  }
}
