import 'package:flutter/material.dart';
import 'task_model.dart';

class TaskDetailPage extends StatelessWidget {
  final Task task;

  const TaskDetailPage({super.key, required this.task});

  // Helper para el tipo de color dependiendo de la tarea
  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Alta':
        return Colors.red;
      case 'Media':
        return Colors.yellow;
      case 'Baja':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Helper para el estado de la tarea
  Color _getCompletedColor(bool completed) {
    // Cambié String por bool
    if (completed) {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle de Tarea")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Fecha límite: ${task.deadline}",
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                Text(
                  "Prioridad: ${task.priority}",
                  style: TextStyle(
                    fontSize: 16,
                    color: _getPriorityColor(task.priority),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "Estado: ${task.completed ? "Completada" : "Pendiente"}",
                  style: TextStyle(
                    fontSize: 16,
                    color: _getCompletedColor(task.completed),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
