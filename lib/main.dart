import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/habit_viewmodel.dart';
import 'views/habit_view.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => HabitViewModel()..loadHabits(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const HabitView(),
    );

  }
}
