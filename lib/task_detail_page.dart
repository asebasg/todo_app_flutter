// lib/task_detail_page.dart ✅
import 'package:flutter/material.dart';
import 'task_model.dart';

class TaskDetailPage extends StatelessWidget {
  final Task task;

  const TaskDetailPage({super.key, required this.task});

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
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "Prioridad: ${task.priority}",
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "Estado: ${task.completed ? "Completada" : "Pendiente"}",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
