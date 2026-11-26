import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/data/repositories/todo_repository.dart';
import 'package:todo_app/data/services/stub_todo_api_service.dart';
import 'package:todo_app/presentation/providers/todo_provider.dart';

TodoProvider _createProvider() {
  final api = StubTodoApiService(latency: Duration.zero);
  return TodoProvider(TodoRepository(api));
}

void main() {
  test('load loads initial data', () async {
    final provider = _createProvider();
    await provider.load();

    expect(provider.status, TodoLoadStatus.loaded);
    expect(provider.todos, hasLength(3));
  });

  test('add adds a task to the beginning of the list with a new id', () async {
    final provider = _createProvider();
    await provider.load();

    final ok = await provider.add('New');

    expect(ok, isTrue);
    expect(provider.todos.first.title, 'New');
    expect(provider.todos.first.id, 4);
    expect(provider.todos, hasLength(4));
  });

  test('toggle toggles the status', () async {
    final provider = _createProvider();
    await provider.load();
    final todo = provider.todos.first;

    await provider.toggle(todo);

    expect(provider.todos.first.isDone, !todo.isDone);
  });

  test('remove deletes a task', () async {
    final provider = _createProvider();
    await provider.load();
    final todo = provider.todos.first;

    final ok = await provider.remove(todo);

    expect(ok, isTrue);
    expect(provider.todos.any((t) => t.id == todo.id), isFalse);
  });

  test('second removal returns false', () async {
    final provider = _createProvider();
    await provider.load();
    final todo = provider.todos.first;

    await provider.remove(todo);
    final ok = await provider.remove(todo);

    expect(ok, isFalse);
  });
}
