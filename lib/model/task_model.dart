import 'dart:ui';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final Color color;
  final DateTime startDate;
  final DateTime endDate;
  final int todoCount;
  final List<TodoModel> todoList;

  const TaskModel({
    required this.todoList,
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.startDate,
    required this.endDate,
    required this.todoCount,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    Color? color,
    DateTime? startDate,
    DateTime? endDate,
    int? todoCount,
    List<TodoModel>? todoList,
  }) {
    return TaskModel(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        color: color ?? this.color,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        todoCount: todoCount ?? this.todoCount,
        todoList: todoList ?? this.todoList,
        );
  }

  String getDateRangeString() {
    final startFormatted = _formatDate(startDate);
    final endFormatted = _formatDate(endDate);
    if (startDate.year == endDate.year &&
        startDate.month == endDate.month &&
        startDate.day == endDate.day) {
      return startFormatted;
    }
    return '$startFormatted - $endFormatted';
  }

  String _formatDate(DateTime date) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month]} ${date.day}';
  }
}

class TodoModel {
  final String? id;
  final String? todoName;

  TodoModel({required this.id, required this.todoName});

  TodoModel copyWIth({String? id, String? todoName}) {
    return TodoModel(id: id ?? this.id, todoName: todoName ?? this.todoName);
  }
}
