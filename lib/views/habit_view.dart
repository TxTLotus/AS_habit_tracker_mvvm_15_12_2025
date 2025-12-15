import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/habit_viewmodel.dart';
import '../models/habit.dart';

String formatDate(String? dateString) {
  if (dateString == null) return '';
  final date = DateTime.parse(dateString);
  return '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year}';
}

class HabitView extends StatelessWidget {
  const HabitView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<HabitViewModel>(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Habit Tracker',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Todos'),
              Tab(text: 'Pendientes'),
              Tab(text: 'Completados'),
            ],
          ),
        ),
        body: vm.isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
          children: [
            _buildHabitList(vm.habits, vm, context),
            _buildHabitList(
              vm.habits
                  .where((h) => !h.completed)
                  .toList(),
              vm,
              context,
            ),
            _buildHabitList(
              vm.habits
                  .where((h) => h.completed)
                  .toList(),
              vm,
              context,
            ),
          ],
        ),
        floatingActionButton:
        FloatingActionButton.extended(
          icon: const Icon(Icons.add),
          label: const Text('Nuevo hábito'),
          onPressed: () =>
              _showAddHabitDialog(context),
        ),
      ),
    );
  }

  Widget _buildHabitList(
      List<Habit> habits,
      HabitViewModel vm,
      BuildContext context,
      ) {
    if (habits.isEmpty) {
      return const Center(
        child: Text(
          'No hay hábitos aquí.',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: habits.length,
      itemBuilder: (_, index) {
        final habit = habits[index];

        return Card(
          margin: const EdgeInsets.symmetric(
              horizontal: 12, vertical: 6),
          elevation: 2,
          child: ListTile(
            title: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  habit.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: habit.completed
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Creado el ${formatDate(habit.date)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            leading: IconButton(
              icon: Icon(
                habit.completed
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: habit.completed
                    ? Colors.green
                    : Colors.grey,
              ),
              onPressed: () {
                vm.toggleHabit(habit);
              },
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    _showEditHabitDialog(
                        context, vm, habit);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete,
                      color: Colors.red),
                  onPressed: () {
                    _confirmDelete(
                        context, vm, habit.id!);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAddHabitDialog(BuildContext context) {
    final TextEditingController controller =
    TextEditingController();
    final vm = context.read<HabitViewModel>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nuevo hábito'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Ej: Tomar agua',
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Guardar'),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                vm.addHabit(controller.text);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }


  void _showEditHabitDialog(
      BuildContext context,
      HabitViewModel vm,
      Habit habit,
      ) {
    final TextEditingController controller =
    TextEditingController(text: habit.name);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Editar hábito'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Nombre del hábito',
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Guardar'),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                vm.updateHabitName(
                    habit, controller.text);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  void _confirmDelete(
      BuildContext context,
      HabitViewModel vm,
      int habitId,
      ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar hábito'),
        content: const Text(
          '¿Estás seguro de que deseas eliminar este hábito?',
        ),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Eliminar'),
            onPressed: () {
              vm.deleteHabit(habitId);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
