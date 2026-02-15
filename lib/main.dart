import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const TerapiasApp());
}

class TerapiasApp extends StatelessWidget {
  const TerapiasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Terapias Holísticas',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A1B9A),
        ),
      ),
      home: const HomePage(),
    );
  }
}
