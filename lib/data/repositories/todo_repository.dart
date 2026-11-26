import '../../domain/todo.dart';
import '../dto/create_todo_dto.dart';
import '../mappers/todo_mapper.dart';
import '../services/todo_api_service.dart';

class TodoRepository {
  TodoRepository(this._api);

  final TodoApiService _api;

  Future<List<Todo>> getTodos() async {
    final dtos = await _api.fetchTodos();
    return dtos.map((dto) => dto.toDomain()).toList();
  }

  Future<Todo> addTodo(String title) async {
    final dto = await _api.createTodo(CreateTodoDto(title: title));
    return dto.toDomain();
  }

  Future<Todo> updateTodo(Todo todo) async {
    final dto = await _api.updateTodo(todo.toDto());
    return dto.toDomain();
  }

  Future<void> deleteTodo(int id) => _api.deleteTodo(id);
}
