class Habit {
  final int? id;
  final String name;
  final bool completed;
  final String? date;

  Habit({
    this.id,
    required this.name,
    required this.completed,
    this.date,
  });

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['Id'],
      name: json['Name'],
      completed: json['Completed'],
      date: json['Date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Name': name,
      'Completed': completed,
    };
  }
}
