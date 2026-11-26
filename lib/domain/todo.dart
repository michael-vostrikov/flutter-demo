class Todo {
  const Todo({
    required this.id,
    required this.title,
    required this.isDone,
  });

  final int id;
  final String title;
  final bool isDone;

  Todo copyWith({String? title, bool? isDone}) => Todo(
        id: id,
        title: title ?? this.title,
        isDone: isDone ?? this.isDone,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Todo &&
          other.id == id &&
          other.title == title &&
          other.isDone == isDone;

  @override
  int get hashCode => Object.hash(id, title, isDone);

  @override
  String toString() => 'Todo(id: $id, title: $title, isDone: $isDone)';
}
