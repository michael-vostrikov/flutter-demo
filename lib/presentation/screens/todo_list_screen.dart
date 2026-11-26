import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';
import '../widgets/add_todo_dialog.dart';
import '../widgets/error_view.dart';
import '../widgets/todo_tile.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: switch (provider.status) {
        TodoLoadStatus.loading =>
          const Center(child: CircularProgressIndicator()),
        TodoLoadStatus.error => ErrorView(
            message: 'Cannot load tasks',
            onRetry: provider.load,
          ),
        TodoLoadStatus.loaded => _TodoList(provider: provider),
      },
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onAdd(context),
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _onAdd(BuildContext context) async {
    final provider = context.read<TodoProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final title = await showAddTodoDialog(context);
    if (title == null) return;

    final ok = await provider.add(title);
    if (!ok) _showError(messenger, 'Cannot add task');
  }
}

class _TodoList extends StatelessWidget {
  const _TodoList({required this.provider});

  final TodoProvider provider;

  @override
  Widget build(BuildContext context) {
    final todos = provider.todos;

    if (todos.isEmpty) {
      return const Center(child: Text('No tasks yet'));
    }

    final messenger = ScaffoldMessenger.of(context);

    return RefreshIndicator(
      onRefresh: provider.load,
      child: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return TodoTile(
            key: ValueKey(todo.id),
            todo: todo,
            onToggle: () async {
              if (!await provider.toggle(todo)) {
                _showError(messenger, 'Cannot update task');
              }
            },
            onDelete: () async {
              if (!await provider.remove(todo)) {
                _showError(messenger, 'Cannot delete task');
              }
            },
          );
        },
      ),
    );
  }
}

void _showError(ScaffoldMessengerState messenger, String text) {
  messenger.showSnackBar(SnackBar(content: Text(text)));
}
