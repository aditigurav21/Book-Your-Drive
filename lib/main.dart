
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SoberBuddyApp());
}

class SoberBuddyApp extends StatefulWidget {
  const SoberBuddyApp({super.key});

  @override
  State<SoberBuddyApp> createState() => _SoberBuddyAppState();
}

class _SoberBuddyAppState extends State<SoberBuddyApp> {
  bool isDark = true;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SoberBuddy',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData.dark().copyWith(
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Arial'),
        ),
      ),
      theme: ThemeData(
        fontFamily: 'Arial',
        primarySwatch: Colors.green,
      ),
      home: HomeScreen(
        isDark: isDark,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}
