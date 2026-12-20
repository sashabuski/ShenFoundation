
import 'package:flutter/material.dart';
import 'features/splash/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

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
