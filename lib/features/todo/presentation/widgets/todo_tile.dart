import 'package:material_ui/material_ui.dart';

import '../../data/todo_item.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    required this.todo,
    required this.onTap,
    required this.onToggle,
    super.key,
  });

  final TodoItem todo;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: todo.isCompleted, onChanged: (_) => onToggle()),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
      subtitle: (todo.description?.isNotEmpty ?? false)
          ? Text(todo.description!)
          : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
