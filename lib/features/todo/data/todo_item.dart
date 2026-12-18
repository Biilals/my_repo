class TodoItem {
  const TodoItem({
    required this.id,
    required this.title,
    this.description,
    required this.isCompleted,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime createdAt;

  static const Object _unset = Object();

  TodoItem copyWith({
    Object? title = _unset,
    Object? description = _unset,
    Object? isCompleted = _unset,
  }) {
    return TodoItem(
      id: id,
      title: title == _unset ? this.title : title as String,
      description: description == _unset
          ? this.description
          : description as String?,
      isCompleted: isCompleted == _unset
          ? this.isCompleted
          : isCompleted as bool,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    return TodoItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      isCompleted: json['isCompleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
