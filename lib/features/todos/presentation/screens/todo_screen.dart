
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/todo_provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos Explorer'),
        actions: [
          PopupMenuButton<SortType>(
            onSelected: p.setSort,
            itemBuilder: (_) => const [
              PopupMenuItem(value: SortType.az, child: Text('A-Z')),
              PopupMenuItem(value: SortType.za, child: Text('Z-A')),
              PopupMenuItem(value: SortType.completedFirst, child: Text('Completed First')),
              PopupMenuItem(value: SortType.incompleteFirst, child: Text('Incomplete First')),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(hintText: "Search todos..."),
              onChanged: p.setSearch,
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(label: Text("All"), selected: p.filter==Filter.all, onSelected: (_)=>p.setFilter(Filter.all)),
              ChoiceChip(label: Text("Completed"), selected: p.filter==Filter.completed, onSelected: (_)=>p.setFilter(Filter.completed)),
              ChoiceChip(label: Text("Pending"), selected: p.filter==Filter.pending, onSelected: (_)=>p.setFilter(Filter.pending)),
            ],
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: p.loadTodos,
              child: ListView.builder(
                itemCount: p.todos.length,
                itemBuilder: (_, i){
                  final t = p.todos[i];
                  final match = p.search.isNotEmpty && t.title.toLowerCase().contains(p.search.toLowerCase());

                  return Card(
                    color: match ? const Color(0xFFFFF9C4) : Colors.white,
                    child: ListTile(
                      leading: Icon(t.completed?Icons.check_circle:Icons.circle_outlined,
                        color: t.completed?Colors.green:Colors.grey),
                      title: Text(t.title, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('ID: ${t.id} • User: ${t.userId}'),
                      trailing: Text(t.completed?'Completed':'Pending'),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: SizedBox(
          height: 56,
          child: Center(child: Text('Showing ${p.visible} of ${p.total}')),
        ),
      ),
    );
  }
}
