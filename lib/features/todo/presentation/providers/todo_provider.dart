import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/todo_item.dart';
import '../../data/todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return TodoRepository();
});

final todoListProvider =
    AsyncNotifierProvider<TodoListNotifier, List<TodoItem>>(
      TodoListNotifier.new,
    );

class TodoListNotifier extends AsyncNotifier<List<TodoItem>> {
  @override
  Future<List<TodoItem>> build() {
    return ref.watch(todoRepositoryProvider).load();
  }

  Future<void> addTodo({required String title, String? description}) async {
    final now = DateTime.now();
    final item = TodoItem(
      id: now.microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
      isCompleted: false,
      createdAt: now,
    );

    await _updateItems([item, ..._currentItems]);
  }

  Future<void> toggleTodo(String id) async {
    await _updateItems([
      for (final item in _currentItems)
        if (item.id == id)
          item.copyWith(isCompleted: !item.isCompleted)
        else
          item,
    ]);
  }

  Future<void> updateTodo(TodoItem updatedItem) async {
    await _updateItems([
      for (final item in _currentItems)
        if (item.id == updatedItem.id) updatedItem else item,
    ]);
  }

  List<TodoItem> get _currentItems => state.value ?? const [];

  Future<void> _updateItems(List<TodoItem> items) async {
    state = AsyncData(items);
    await ref.read(todoRepositoryProvider).save(items);
  }
}
