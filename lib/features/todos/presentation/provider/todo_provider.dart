
import 'package:flutter/material.dart';
import '../../domain/entities/todo.dart';
import '../../domain/usecases/get_todos.dart';

enum Filter { all, completed, pending }
enum SortType { az, za, completedFirst, incompleteFirst }

class TodoProvider extends ChangeNotifier {
  final GetTodos getTodos;
  TodoProvider(this.getTodos);

  List<Todo> _all = [];
  List<Todo> _visible = [];

  String search = '';
  Filter filter = Filter.all;
  SortType sort = SortType.az;

  List<Todo> get todos => _visible;
  int get total => _all.length;
  int get visible => _visible.length;

  Future<void> loadTodos() async {
    _all = await getTodos();
    apply();
  }

  void setSearch(String v){ search=v; apply();}
  void setFilter(Filter f){ filter=f; apply();}
  void setSort(SortType s){ sort=s; apply();}

  void apply(){
    _visible = List.from(_all);

    if(filter==Filter.completed){
      _visible = _visible.where((e)=>e.completed).toList();
    } else if(filter==Filter.pending){
      _visible = _visible.where((e)=>!e.completed).toList();
    }

    if(search.isNotEmpty){
      _visible = _visible.where((e)=>e.title.toLowerCase().contains(search.toLowerCase())).toList();
    }

    switch(sort){
      case SortType.az: _visible.sort((a,b)=>a.title.compareTo(b.title)); break;
      case SortType.za: _visible.sort((a,b)=>b.title.compareTo(a.title)); break;
      case SortType.completedFirst: _visible.sort((a,b)=>(b.completed?1:0).compareTo(a.completed?1:0)); break;
      case SortType.incompleteFirst: _visible.sort((a,b)=>(a.completed?1:0).compareTo(b.completed?1:0)); break;
    }

    notifyListeners();
  }
}
