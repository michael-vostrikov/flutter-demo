import '../dto/create_todo_dto.dart';
import '../dto/todo_dto.dart';

abstract interface class TodoApiService {
  Future<List<TodoDto>> fetchTodos();

  Future<TodoDto> createTodo(CreateTodoDto request);

  Future<TodoDto> updateTodo(TodoDto todo);

  Future<void> deleteTodo(int id);
}
