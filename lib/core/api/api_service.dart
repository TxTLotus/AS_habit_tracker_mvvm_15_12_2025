import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/habit.dart';

class ApiService {
  static const String baseUrl = 'http://saidprojects.somee.com/api';

  Future<List<Habit>> getHabits() async {
    final response = await http.get(Uri.parse('$baseUrl/habits'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Habit.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener hábitos');
    }
  }

  Future<Habit> addHabit(Habit habit) async {
    final response = await http.post(
      Uri.parse('$baseUrl/habits'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(habit.toJson()),
    );
    if (response.statusCode == 200) {
      return Habit.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error al crear hábito');
    }
  }

  Future<void> updateHabit(Habit habit) async {
    final response = await http.put(
      Uri.parse('$baseUrl/habits/${habit.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(habit.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al actualizar hábito');
    }
  }

  Future<void> deleteHabit(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/habits/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al eliminar hábito');
    }
  }
}
