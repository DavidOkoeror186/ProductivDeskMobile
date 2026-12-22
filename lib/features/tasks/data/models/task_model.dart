import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String? id;
  final String title;
  final String description;
  final Color color;
  final DateTime startDate;
  final DateTime endDate;
  final int todoCount;
  final DateTime createdAt;
  final String? priority;
  final DateTime updatedAt;
  final DateTime? completedAt;
  final bool completed;
  final String? groupId;
  final String? userId;
  final String? updatedBy;
  final List<TodoModel> todoList;
  final List<dynamic>? assignedTo;

  const TaskModel({
    required this.todoList,
    this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.updatedAt,
    this.assignedTo,
    this.completedAt,
    required this.todoCount,
    this.priority,
    this.updatedBy,
    this.userId,
    this.completed = false,
    this.groupId,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    Color? color,
    DateTime? startDate,
    DateTime? endDate,
    String? userId,
    String? groupId,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? completed,
    DateTime? completedAt,
    int? todoCount,
    String? updatedBy,
    List<TodoModel>? todoList,
    String? priority,
    List<dynamic>? assignedTo,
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
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      completed: completed ?? this.completed,
      priority: priority ?? this.priority,
      assignedTo: assignedTo ?? this.assignedTo,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'color': color.toARGB32(),
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'todoCount': todoCount,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'completed': completed,
      'completedAt': completed ? FieldValue.serverTimestamp() : null,
      'updatedBy': updatedBy,
      'groupId': groupId,
      'priority': priority,
      'userId': userId,
      'assignedTo': assignedTo,
      'todoList': todoList.map((t) => t.toMap()).toList(),
    };
  }

  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    return TaskModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      color: Color(map['color'] ?? 0xFF000000),
      startDate: (map['startDate'] as Timestamp).toDate(),
      endDate: (map['endDate'] as Timestamp).toDate(),
      completedAt: map['completedAt'] != null
          ? (map['completedAt'] as Timestamp).toDate()
          : null,
      assignedTo: map['assignedTo'] ?? [],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt: (map['updatedAt'] as Timestamp).toDate(),
      completed: map['completed'] ?? false,
      updatedBy: map['updatedBy'],
      groupId: map['groupId'],
      userId: map['userId'],
      priority: map['priority'],
      todoCount: map['todoCount'] ?? 0,
      todoList: (map['todoList'] as List<dynamic>? ?? [])
          .map((item) => TodoModel.fromMap(item as Map<String, dynamic>))
          .toList(),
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

  TodoModel({this.id, this.todoName});

  TodoModel copyWith({String? id, String? todoName}) {
    return TodoModel(id: id ?? this.id, todoName: todoName ?? this.todoName);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'todoName': todoName,
    };
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      todoName: map['todoName'],
    );
  }
}
