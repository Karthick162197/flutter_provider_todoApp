
import '../../domain/entities/todo.dart';
import '../../domain/repository/todo_repository.dart';
import '../datasource/todo_remote_datasource.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remote;
  TodoRepositoryImpl(this.remote);

  @override
  Future<List<Todo>> getTodos() async => await remote.fetchTodos();
}
