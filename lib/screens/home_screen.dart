import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/firebase_service.dart';
import '../widgets/todo_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseService _firebaseService = FirebaseService();

  // Lista local de TODOs para demostración (reemplazar con Stream de Firebase)
  List<TodoModel> _todos = [];

  @override
  void initState() {
    super.initState();
    _loadDemoData();
  }

  // Cargar datos de demostración
  void _loadDemoData() {
    setState(() {
      _todos = [
        TodoModel(
          id: '1',
          title: 'Configurar Firebase',
          description: 'Agregar Firebase a la app y configurar Firestore',
          createdAt: DateTime.now(),
        ),
        TodoModel(
          id: '2',
          title: 'Implementar autenticación',
          description: 'Agregar login y registro de usuarios',
          createdAt: DateTime.now(),
          isCompleted: true,
        ),
      ];
    });
  }

  void _showAddTodoDialog() {
    showDialog(
      context: context,
      builder: (context) => TodoDialog(
        onSave: (title, description) async {
          final newTodo = TodoModel(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: title,
            description: description,
            createdAt: DateTime.now(),
          );

          // TODO: Descomentar cuando Firebase esté configurado
          // await _firebaseService.addTodo(newTodo);

          setState(() {
            _todos.insert(0, newTodo);
          });

          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('TODO agregado')));
          }
        },
      ),
    );
  }

  void _showEditTodoDialog(TodoModel todo) {
    showDialog(
      context: context,
      builder: (context) => TodoDialog(
        todo: todo,
        onSave: (title, description) async {
          final updatedTodo = todo.copyWith(
            title: title,
            description: description,
            updatedAt: DateTime.now(),
          );

          // TODO: Descomentar cuando Firebase esté configurado
          // await _firebaseService.updateTodo(updatedTodo);

          setState(() {
            final index = _todos.indexWhere((t) => t.id == todo.id);
            if (index != -1) {
              _todos[index] = updatedTodo;
            }
          });

          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('TODO actualizado')));
          }
        },
      ),
    );
  }

  Future<void> _toggleTodoStatus(TodoModel todo) async {
    final updatedTodo = todo.copyWith(
      isCompleted: !todo.isCompleted,
      updatedAt: DateTime.now(),
    );

    // TODO: Descomentar cuando Firebase esté configurado
    // await _firebaseService.toggleTodoStatus(todo.id, !todo.isCompleted);

    setState(() {
      final index = _todos.indexWhere((t) => t.id == todo.id);
      if (index != -1) {
        _todos[index] = updatedTodo;
      }
    });
  }

  Future<void> _deleteTodo(TodoModel todo) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar TODO'),
        content: Text('¿Estás seguro de eliminar "${todo.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      // TODO: Descomentar cuando Firebase esté configurado
      // await _firebaseService.deleteTodo(todo.id);

      setState(() {
        _todos.removeWhere((t) => t.id == todo.id);
      });

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('TODO eliminado')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO App - Firebase'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Configuración Firebase'),
                  content: const Text(
                    'Esta app está lista para usar Firebase.\n\n'
                    'Para conectar Firebase:\n'
                    '1. Configura Firebase en tu proyecto\n'
                    '2. Descomenta el código en FirebaseService\n'
                    '3. Descomenta las llamadas en HomeScreen',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Entendido'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _todos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay TODOs',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Presiona + para agregar uno',
                    style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) => _toggleTodoStatus(todo),
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (todo.description.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            todo.description,
                            style: TextStyle(
                              decoration: todo.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ],
                        const SizedBox(height: 4),
                        Text(
                          'Creado: ${_formatDate(todo.createdAt)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showEditTodoDialog(todo),
                          color: Colors.blue,
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deleteTodo(todo),
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        tooltip: 'Agregar TODO',
        child: const Icon(Icons.add),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
