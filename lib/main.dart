import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const Practice4App());
}

class Practice4App extends StatelessWidget {
  const Practice4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 4',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}