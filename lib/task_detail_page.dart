// lib/task_detail_page.dart
import 'package:flutter/material.dart';

class TaskDetailPage extends StatelessWidget {
  final String task;

  const TaskDetailPage({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle de la Tarea")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Aquí podrías agregar más detalles sobre la tarea, como fecha de vencimiento, prioridad o comentarios.",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context); // vuelve a la lista
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Volver"),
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
