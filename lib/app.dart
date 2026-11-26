import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repositories/todo_repository.dart';
import 'presentation/providers/todo_provider.dart';
import 'presentation/screens/todo_list_screen.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key, required this.repository});

  final TodoRepository repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoProvider(repository)..load(),
      child: MaterialApp(
        title: 'Tasks',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const TodoListScreen(),
      ),
    );
  }
}
