import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/todo_item.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_form_dialog.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({required this.todoId, super.key});

  final String todoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todoListProvider);

    return todosAsync.when(
      data: (todos) {
        final matches = todos.where((todo) => todo.id == todoId);

        if (matches.isEmpty) {
          return const Scaffold(body: Center(child: Text('Task not found')));
        }

        final todo = matches.first;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Details'),
            actions: [
              IconButton(
                onPressed: () => _editTodo(context, ref, todo),
                icon: const Icon(Icons.edit),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    todo.isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: todo.isCompleted ? Colors.green : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      todo.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Description',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                (todo.description?.isNotEmpty ?? false)
                    ? todo.description!
                    : 'No description provided.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) =>
          const Scaffold(body: Center(child: Text('Failed to load task'))),
    );
  }

  Future<void> _editTodo(
    BuildContext context,
    WidgetRef ref,
    TodoItem todo,
  ) async {
    final result = await showDialog<TodoFormResult>(
      context: context,
      builder: (context) => TodoFormDialog(
        initialTitle: todo.title,
        initialDescription: todo.description,
      ),
    );

    if (result == null || !context.mounted) {
      return;
    }

    await ref
        .read(todoListProvider.notifier)
        .updateTodo(
          TodoItem(
            id: todo.id,
            title: result.title,
            description: result.description,
            isCompleted: todo.isCompleted,
            createdAt: todo.createdAt,
          ),
        );
  }
}
