import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../../data/repositories/todo_repository.dart';
import '../../domain/todo.dart';

enum TodoLoadStatus { loading, loaded, error }

class TodoProvider extends ChangeNotifier {
  TodoProvider(this._repository);

  final TodoRepository _repository;

  TodoLoadStatus _status = TodoLoadStatus.loading;
  List<Todo> _todos = [];
  bool _disposed = false;

  TodoLoadStatus get status => _status;

  UnmodifiableListView<Todo> get todos => UnmodifiableListView(_todos);

  Future<void> load() async {
    _status = TodoLoadStatus.loading;
    notifyListeners();
    try {
      _todos = await _repository.getTodos();
      _status = TodoLoadStatus.loaded;
    } catch (_) {
      _status = TodoLoadStatus.error;
    }
    notifyListeners();
  }

  Future<bool> add(String title) async {
    try {
      final created = await _repository.addTodo(title);
      _todos = [created, ..._todos];
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> toggle(Todo todo) async {
    try {
      final updated =
          await _repository.updateTodo(todo.copyWith(isDone: !todo.isDone));
      _todos = [
        for (final t in _todos) t.id == updated.id ? updated : t,
      ];
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> remove(Todo todo) async {
    try {
      await _repository.deleteTodo(todo.id);
      _todos = _todos.where((t) => t.id != todo.id).toList();
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  // response can come after the screen is closed, this is a protection from notify after dispose
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
