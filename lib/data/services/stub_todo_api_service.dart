import '../dto/create_todo_dto.dart';
import '../dto/todo_dto.dart';
import 'todo_api_service.dart';

/// Server stub. Keeps data in memory and emulates network delay.
class StubTodoApiService implements TodoApiService {
  FakeTodoApiService({
    this.latency = const Duration(milliseconds: 100),
    List<Map<String, dynamic>>? initialData,
  })  : _db = initialData ?? _seed(),
        _nextId = _maxId(initialData ?? _seed()) + 1;

  final Duration latency;

  final List<Map<String, dynamic>> _db;
  int _nextId;

  @override
  Future<List<TodoDto>> fetchTodos() async {
    await Future<void>.delayed(latency);
    return _db.map(TodoDto.fromJson).toList();
  }

  @override
  Future<TodoDto> createTodo(CreateTodoDto request) async {
    await Future<void>.delayed(latency);
    final json = {'id': _nextId++, ...request.toJson()};
    _db.insert(0, json);
    return TodoDto.fromJson(json);
  }

  @override
  Future<TodoDto> updateTodo(TodoDto todo) async {
    await Future<void>.delayed(latency);
    final index = _db.indexWhere((e) => e['id'] == todo.id);
    if (index == -1) {
      throw Exception('Task ${todo.id} not found');
    }
    _db[index] = todo.toJson();
    return TodoDto.fromJson(_db[index]);
  }

  @override
  Future<void> deleteTodo(int id) async {
    await Future<void>.delayed(latency);
    final before = _db.length;
    _db.removeWhere((e) => e['id'] == id);
    if (_db.length == before) {
      throw Exception('Task $id not found');
    }
  }

  static List<Map<String, dynamic>> _seed() => [
        {'id': 3, 'title': 'Write tests', 'completed': false},
        {'id': 2, 'title': 'Learn about Provider', 'completed': true},
        {'id': 1, 'title': 'Install Flutter', 'completed': true},
      ];

  static int _maxId(List<Map<String, dynamic>> data) => data.fold<int>(
        0,
        (max, e) => (e['id'] as int) > max ? e['id'] as int : max,
      );
}
