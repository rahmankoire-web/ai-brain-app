// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/ai_brain_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AIBrainApp());
}

class AIBrainApp extends StatelessWidget {
  const AIBrainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Brain',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AIBrainScreen(),
    );
  }
}
