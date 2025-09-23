// lib/tasks_page.dart ✅
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'task_detail_page.dart';
import 'task_model.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TextEditingController _controller = TextEditingController();
  List<Task> tasks = [];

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
    } else {
      setState(() {
        tasks = [];
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("tasks", Task.encode(tasks));
  }

  void _addTaskFromController() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;

    final task = Task(
      title: title,
      deadline: DateTime.now().toString().split(' ')[0],
      priority: 'Media',
    );

    setState(() {
      tasks.add(task);
    });
    _controller.clear();
    _saveTasks();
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
    String deadline = DateTime.now().toString().split(' ')[0];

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
                                deadline = pickedDate.toString().split(' ')[0];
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
                    final title = titleController.text.trim();
                    if (title.isNotEmpty) {
                      _addTask(
                        Task(
                          title: title,
                          deadline: deadline,
                          priority: priority,
                        ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Tareas")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: "Nueva tarea"),
                    onSubmitted: (_) => _addTaskFromController(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _addTaskFromController,
                ),
                IconButton(
                  icon: const Icon(Icons.add_box_outlined),
                  tooltip: 'Agregar con más opciones',
                  onPressed: _showAddTaskDialog,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Dismissible(
                  key: Key(task.title + index.toString()),
                  onDismissed: (direction) => _removeTask(index),
                  background: Container(color: Colors.red),
                  child: Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (value) => _toggleCompleted(index, value),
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
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
