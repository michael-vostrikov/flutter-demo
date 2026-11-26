import 'package:flutter/material.dart';

import 'app.dart';
import 'data/repositories/todo_repository.dart';
import 'data/services/stub_todo_api_service.dart';

void main() {
  final apiService = StubTodoApiService();
  final repository = TodoRepository(apiService);

  runApp(TodoApp(repository: repository));
}
