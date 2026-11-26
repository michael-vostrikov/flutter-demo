import '../../domain/todo.dart';
import '../dto/todo_dto.dart';

extension TodoDtoMapper on TodoDto {
  Todo toDomain() => Todo(id: id, title: title, isDone: completed);
}

extension TodoEntityMapper on Todo {
  TodoDto toDto() => TodoDto(id: id, title: title, completed: isDone);
}
