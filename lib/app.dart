import 'package:flutter/material.dart';

import 'features/auth/login_screen.dart';

class I2DApp extends StatelessWidget {
  const I2DApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I2D',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
