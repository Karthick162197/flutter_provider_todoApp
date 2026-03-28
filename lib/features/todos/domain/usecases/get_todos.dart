
import '../entities/todo.dart';
import '../repository/todo_repository.dart';

class GetTodos {
  final TodoRepository repository;
  GetTodos(this.repository);
  Future<List<Todo>> call() async => await repository.getTodos();
}
