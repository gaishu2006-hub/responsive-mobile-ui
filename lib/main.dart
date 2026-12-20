import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TaskThreeApp());
}

class TaskThreeApp extends StatefulWidget {
  const TaskThreeApp({super.key});

  @override
  State<TaskThreeApp> createState() => _TaskThreeAppState();
}

class _TaskThreeAppState extends State<TaskThreeApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() => _themeMode = isDark ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 03 • Responsive UI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AppShell(onThemeChanged: _toggleTheme, isDark: _themeMode == ThemeMode.dark),
    );
  }
}
