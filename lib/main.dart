
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/todos/presentation/provider/todo_provider.dart';
import 'features/todos/presentation/screens/todo_screen.dart';
import 'features/todos/data/datasource/todo_remote_datasource.dart';
import 'features/todos/data/repository/todo_repository_impl.dart';
import 'features/todos/domain/usecases/get_todos.dart';

void main() {
  final repo = TodoRepositoryImpl(TodoRemoteDataSource());

  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoProvider(GetTodos(repo))..loadTodos(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TodoScreen());
  }
}
