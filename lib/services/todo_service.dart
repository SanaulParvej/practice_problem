import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';

class TodoService {
  static const String _todosKey = 'todos';
  static TodoService? _instance;
  List<Todo> _todos = [];

  // Private constructor for singleton
  TodoService._();

  // Singleton instance getter
  static TodoService get instance {
    _instance ??= TodoService._();
    return _instance!;
  }

  List<Todo> get todos => List.unmodifiable(_todos);

  Future<void> loadTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todosJson = prefs.getStringList(_todosKey) ?? [];
      _todos = todosJson
          .map((json) => Todo.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      _todos = [];
    }
  }

  Future<void> saveTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todosJson = _todos.map((todo) => jsonEncode(todo.toJson())).toList();
      await prefs.setStringList(_todosKey, todosJson);
    } catch (e) {
      // Handle error silently or show user notification
    }
  }

  Future<void> addTodo(Todo todo) async {
    _todos.add(todo);
    await saveTodos();
  }

  Future<void> updateTodo(Todo updatedTodo) async {
    final index = _todos.indexWhere((todo) => todo.id == updatedTodo.id);
    if (index != -1) {
      _todos[index] = updatedTodo;
      await saveTodos();
    }
  }

  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((todo) => todo.id == id);
    await saveTodos();
  }

  Future<void> toggleTodoCompletion(String id) async {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].copyWith(isCompleted: !_todos[index].isCompleted);
      await saveTodos();
    }
  }

  List<Todo> getCompletedTodos() {
    return _todos.where((todo) => todo.isCompleted).toList();
  }

  List<Todo> getPendingTodos() {
    return _todos.where((todo) => !todo.isCompleted).toList();
  }

  List<Todo> getTodosByPriority(Priority priority) {
    return _todos.where((todo) => todo.priority == priority).toList();
  }

  List<Todo> searchTodos(String query) {
    if (query.isEmpty) return _todos;
    
    final lowercaseQuery = query.toLowerCase();
    return _todos.where((todo) {
      return todo.title.toLowerCase().contains(lowercaseQuery) ||
             todo.description.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  int get totalTodos => _todos.length;
  int get completedTodosCount => getCompletedTodos().length;
  int get pendingTodosCount => getPendingTodos().length;
}
