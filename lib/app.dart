import 'package:flutter/material.dart';
import 'UI/Widgets/navigation_bar.dart';

class KidExplorerApp extends StatelessWidget {
  const KidExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Kids Explorer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 4, 207, 31),
        ),
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
          bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          labelLarge: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        useMaterial3: true,
      ),
      home: const AppNavigationBar(),
    );
  }
}
