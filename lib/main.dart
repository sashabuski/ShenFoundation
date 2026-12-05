
import 'package:flutter/material.dart';
import 'features/splash/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShenApp());
}

class ShenApp extends StatelessWidget {
  const ShenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Shen Foundation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF303E20),
      ),
      home: const SplashScreen(),
    );
  }
}
