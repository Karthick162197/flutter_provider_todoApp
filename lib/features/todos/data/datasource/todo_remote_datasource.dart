
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/todo_model.dart';

class TodoRemoteDataSource {
  Future<List<TodoModel>> fetchTodos() async {
    final res = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos/'));
    final data = json.decode(res.body) as List;
    return data.map((e) => TodoModel.fromJson(e)).toList();
  }
}
