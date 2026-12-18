import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'todo_item.dart';

class TodoRepository {
  static const String _storageKey = 'todo_items';

  Future<List<TodoItem>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final encodedItems = preferences.getStringList(_storageKey) ?? const [];

    return encodedItems
        .map(
          (encodedItem) => TodoItem.fromJson(
            jsonDecode(encodedItem) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> save(List<TodoItem> items) async {
    final preferences = await SharedPreferences.getInstance();
    final encodedItems = items
        .map((item) => jsonEncode(item.toJson()))
        .toList(growable: false);

    await preferences.setStringList(_storageKey, encodedItems);
  }
}
