import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/todo_item.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_form_dialog.dart';
import '../widgets/todo_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todoListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: todosAsync.when(
        data: (todos) {
          if (todos.isEmpty) {
            return const Center(child: Text('No tasks yet'));
          }

          return ListView.separated(
            itemCount: todos.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final todo = todos[index];

              return TodoTile(
                todo: todo,
                onTap: () => context.push('/todos/${todo.id}'),
                onToggle: () =>
                    ref.read(todoListProvider.notifier).toggleTodo(todo.id),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('Failed to load tasks')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addTodo(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _addTodo(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<TodoFormResult>(
      context: context,
      builder: (context) => const TodoFormDialog(),
    );

    if (result == null || !context.mounted) {
      return;
    }

    await ref
        .read(todoListProvider.notifier)
        .addTodo(title: result.title, description: result.description);
  }
}
