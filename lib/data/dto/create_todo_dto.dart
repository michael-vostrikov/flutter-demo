class CreateTodoDto {
  const CreateTodoDto({required this.title, this.completed = false});

  final String title;
  final bool completed;

  Map<String, dynamic> toJson() => {
        'title': title,
        'completed': completed,
      };
}
