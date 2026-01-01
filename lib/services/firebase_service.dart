import '../models/todo_model.dart';

class FirebaseService {
  // TODO: Inicializar Firebase aquí
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // final String _collection = 'todos';

  FirebaseService() {
    // TODO: Inicializar Firebase
    print('FirebaseService inicializado - Configura Firebase aquí');
  }

  // Obtener todos los TODOs
  Stream<List<TodoModel>> getTodos() {
    // TODO: Implementar con Firebase
    // return _firestore.collection(_collection)
    //   .orderBy('createdAt', descending: true)
    //   .snapshots()
    //   .map((snapshot) => snapshot.docs
    //     .map((doc) => TodoModel.fromMap(doc.data(), doc.id))
    //     .toList());

    // Por ahora, retorna una lista vacía
    return Stream.value([]);
  }

  // Agregar un TODO
  Future<void> addTodo(TodoModel todo) async {
    // TODO: Implementar con Firebase
    // await _firestore.collection(_collection).add(todo.toMap());

    print('TODO agregado: ${todo.title}');
    await Future.delayed(Duration(milliseconds: 500));
  }

  // Actualizar un TODO
  Future<void> updateTodo(TodoModel todo) async {
    // TODO: Implementar con Firebase
    // await _firestore.collection(_collection).doc(todo.id).update(todo.toMap());

    print('TODO actualizado: ${todo.title}');
    await Future.delayed(Duration(milliseconds: 500));
  }

  // Eliminar un TODO
  Future<void> deleteTodo(String id) async {
    // TODO: Implementar con Firebase
    // await _firestore.collection(_collection).doc(id).delete();

    print('TODO eliminado: $id');
    await Future.delayed(Duration(milliseconds: 500));
  }

  // Marcar TODO como completado/incompleto
  Future<void> toggleTodoStatus(String id, bool isCompleted) async {
    // TODO: Implementar con Firebase
    // await _firestore.collection(_collection).doc(id).update({
    //   'isCompleted': isCompleted,
    //   'updatedAt': DateTime.now().toIso8601String(),
    // });

    print('TODO $id marcado como ${isCompleted ? "completado" : "incompleto"}');
    await Future.delayed(Duration(milliseconds: 500));
  }
}
