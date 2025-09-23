import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'task_detail_page.dart';
import 'task_model.dart';
import 'notification_service.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = [];
  String filter = "Todas"; // Filtro activo

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksData = prefs.getString("tasks");
    if (tasksData != null) {
      setState(() {
        tasks = Task.decode(tasksData);
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("tasks", Task.encode(tasks));
  }

  void _addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
    _saveTasks();
  }

  void _removeTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
    _saveTasks();
  }

  void _toggleCompleted(int index, bool? value) {
    setState(() {
      tasks[index].completed = value ?? false;
    });
    _saveTasks();
  }

  void _showAddTaskDialog() {
    final titleController = TextEditingController();
    String priority = "Media";
    String deadline = DateTime.now().toString().split(" ")[0];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Nueva tarea"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: "Título"),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text("Fecha límite: "),
                        Text(deadline),
                        IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              setDialogState(() {
                                deadline = pickedDate.toString().split(" ")[0];
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    DropdownButton<String>(
                      value: priority,
                      items: ["Alta", "Media", "Baja"].map((p) {
                        return DropdownMenuItem(value: p, child: Text(p));
                      }).toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          priority = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancelar"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty) {
                      final task = Task(
                        title: titleController.text,
                        deadline: deadline,
                        priority: priority,
                      );
                      _addTask(task);

                      // Programar notificación el mismo día a las 9 AM
                      final scheduledDate = DateTime.parse(
                        deadline,
                      ).add(const Duration(hours: 9));
                      NotificationService.showNotification(
                        DateTime.now().millisecondsSinceEpoch ~/
                            1000, // ID único
                        "Recordatorio de tarea",
                        "No olvides: ${task.title}",
                        scheduledDate,
                      );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Guardar"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Método para aplicar filtro
  List<Task> _getFilteredTasks() {
    if (filter == "Todas") return tasks;
    if (filter == "Pendientes") {
      return tasks.where((t) => !t.completed).toList();
    }
    if (filter == "Completadas") {
      return tasks.where((t) => t.completed).toList();
    }
    if (filter == "Alta" || filter == "Media" || filter == "Baja") {
      return tasks.where((t) => t.priority == filter).toList();
    }
    return tasks;
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = _getFilteredTasks();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Tareas"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                filter = value;
              });
            },
            itemBuilder: (context) {
              return [
                "Todas",
                "Pendientes",
                "Completadas",
                "Alta",
                "Media",
                "Baja",
              ].map((option) {
                return PopupMenuItem(value: option, child: Text(option));
              }).toList();
            },
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: filteredTasks.isEmpty
          ? const Center(child: Text("No hay tareas con este filtro"))
          : ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];
                return Dismissible(
                  key: Key(task.title + index.toString()),
                  onDismissed: (direction) {
                    _removeTask(index);
                  },
                  background: Container(color: Colors.red),
                  child: Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (value) {
                          final originalIndex = tasks.indexOf(
                            filteredTasks[index],
                          );
                          _toggleCompleted(originalIndex, value);
                        },
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.completed
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text(
                        "Fecha: ${task.deadline} • Prioridad: ${task.priority}",
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskDetailPage(task: task),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
