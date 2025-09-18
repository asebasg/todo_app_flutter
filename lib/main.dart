import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
    );
  }
}

// * Pagina de registro/login
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  // Simulación de "base de datos" con un Map
  final Map<String, String> _users = {
    "usuario1": "1234",
    "admin": "admin123",
    "asebasg": "1013",
    "a": "a",
  };

  String _message = "";

  void _login() {
    String user = _userController.text.trim();
    String pass = _passController.text.trim();

    if (_users.containsKey(user) && _users[user] == pass) {
      setState(() {
        _message = "✅ Bienvenido, $user";
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardPage(username: user)),
      );
    } else {
      setState(() {
        _message = "❌ Usuario o contraseña incorrectos";
      });
    }
  }

  void _goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterPage(users: _users)),
    ).then((_) {
      // Refrescar la pantalla al volver
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[300],
        title: Row(
          children: [
            Image.asset("icons/icon-todo.png", height: 40, fit: BoxFit.cover),
            const SizedBox(width: 8), // espacio entre imagen y texto
            const Text("TODO App"),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _userController,
              decoration: const InputDecoration(
                labelText: "Usuario",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Contraseña",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.all(3.0),
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[500],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Ingresar",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  margin: const EdgeInsets.all(3.0),
                  child: TextButton(
                    onPressed: _goToRegister,
                    child: const Text(
                      "Crear cuenta",
                      // style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _message,
              style: const TextStyle(fontSize: 16, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}

// * Pagina de registro
class RegisterPage extends StatefulWidget {
  final Map<String, String> users;

  const RegisterPage({super.key, required this.users});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _newUserController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();

  String _message = "";

  void _register() {
    String user = _newUserController.text.trim();
    String pass = _newPassController.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      setState(() {
        _message = "❗ Los campos no pueden estar vacíos";
      });
      return;
    }
    if (widget.users.containsKey(user)) {
      setState(() {
        _message = "❗ El usuario ya existe";
      });
    } else {
      widget.users[user] = pass;
      setState(() {
        _message = "✅ Usuario registrado con éxito";
      });

      // Volver al login después de un segundo
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro"),
        backgroundColor: Colors.amber[300],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _newUserController,
              decoration: const InputDecoration(
                labelText: "Nuevo usuario",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _newPassController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Nueva contraseña",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _register,
              child: const Text("Registrar"),
            ),
            const SizedBox(height: 20),
            Text(
              _message,
              style: const TextStyle(fontSize: 16, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}

// * Pagina de inicio (home)
// ! REVISAR
///
// - Agregar - pagina 22:

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String name = "Nombre de Usuario";
  String email = "correo@ejemplo.com";
  String bio = "Aquí va una breve descripción del usuario.";
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString("name") ?? name;
      email = prefs.getString("email") ?? email;
      bio = prefs.getString("bio") ?? bio;
    });
  }

  Future<void> _saveProfile(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  void _editField(
    String field,
    String currentValue,
    Function(String) onSave,
    String key,
  ) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Editar $field"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              final newValue = controller.text;
              onSave(newValue);
              _saveProfile(key, newValue);
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/avatar.png"),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(name),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField(
                    "Nombre",
                    name,
                    (v) => setState(() => name = v),
                    "name",
                  ),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.email),
                title: Text(email),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField(
                    "Correo",
                    email,
                    (v) => setState(() => email = v),
                    "email",
                  ),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info),
                title: Text(bio),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField(
                    "Biografía",
                    bio,
                    (v) => setState(() => bio = v),
                    "bio",
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // ElevatedButton.icon(
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const TasksPage()),
            //     );
            //   },
            //   icon: const Icon(Icons.list),
            //   label: const Text("Ir a Tareas"),
            // ),
          ],
        ),
      ),
    );
  }
}

// * Pestaña de tareas
class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final List<String> _tasks = [
    "Aprender Flutter",
    "Repasar widgets",
    "Hacer login",
  ];
  final TextEditingController _taskController = TextEditingController();

  void _addTask() {
    final text = _taskController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _tasks.add(text);
    });
    _taskController.clear();
  }

  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Tareas"),
        backgroundColor: Colors.lightGreen[300],
      ),
      body: Column(
        children: [
          const SizedBox(height: 30), // Espacio entre AppBar y el texto
          const Text(
            "Aqui podras gestionar tus tareas",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10), // Espaciado entre textos
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth:
                    400, // ancho máximo para que no ocupe toda la pantalla
                minWidth: 200, // ancho mínimo para responsividad
              ),
              child: Card(
                elevation: 5,
                color: Colors.blue[100],
                child: Container(
                  margin: const EdgeInsets.all(5.0),
                  padding: const EdgeInsets.all(6.0),
                  child: const ListTile(
                    leading: Icon(
                      Icons.lightbulb,
                      size: 30,
                      color: Colors.blueAccent,
                    ),
                    title: Text(
                      "Protip: Para eliminar una tarea, desliza hacia la izquierda.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10), // Espaciado entre textos
          // Caja de texto para agregar tareas
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      labelText: "Nueva tarea",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text("Agregar"),
                ),
              ],
            ),
          ),
          // Lista de tareas
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, i) {
                final item = _tasks[i];
                return Dismissible(
                  key: ValueKey(item + i.toString()),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _removeTask(i),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(item),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TaskDetailPage(task: item),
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
    );
  }
}

// * Detalles de tareas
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
                  "Descripción:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Aquí podrías agregar más detalles sobre la tarea, como fecha de vencimiento prioridad o comentarios.",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context); // volver a la lista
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

// * Dashboard page
class DashboardPage extends StatefulWidget {
  final String username;

  const DashboardPage({super.key, required this.username});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(username: widget.username), // Perfil
      const TasksPage(), // Tareas
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Tareas"),
        ],
      ),
    );
  }
}

// - PAGINA 29
