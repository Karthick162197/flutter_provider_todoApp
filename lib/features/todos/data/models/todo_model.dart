
import '../../domain/entities/todo.dart';

class TodoModel extends Todo {
  TodoModel({required super.userId, required super.id, required super.title, required super.completed});

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }
}
