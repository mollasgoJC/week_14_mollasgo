import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() => runApp(const JajoApp());

class JajoApp extends StatelessWidget {
  const JajoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JAJO',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00B98B)),
      ),
      home: const LoginScreen(),
    );
  }
}
