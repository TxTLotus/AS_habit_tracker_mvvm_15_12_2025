import 'package:flutter/material.dart';
import '../core/api/api_service.dart';
import '../models/habit.dart';

class HabitViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Habit> habits = [];
  bool isLoading = false;

  Future<void> loadHabits() async {
    isLoading = true;
    notifyListeners();

    try {
      habits = await _apiService.getHabits();
    } catch (e) {
      debugPrint('Error API: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addHabit(String name) async {
    final habit = Habit(name: name, completed: false);
    await _apiService.addHabit(habit);
    await loadHabits();
  }
  Future<void> updateHabitName(Habit habit, String newName) async {
    final updated = Habit(
      id: habit.id,
      name: newName,
      completed: habit.completed,
    );

    await _apiService.updateHabit(updated);
    await loadHabits();
  }

  Future<void> toggleHabit(Habit habit) async {
    final updated = Habit(
      id: habit.id,
      name: habit.name,
      completed: !habit.completed,
    );
    await _apiService.updateHabit(updated);
    await loadHabits();
  }

  Future<void> deleteHabit(int id) async {
    await _apiService.deleteHabit(id);
    await loadHabits();
  }
}
