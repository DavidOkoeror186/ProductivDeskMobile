import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/firestore_parsing.dart';

enum TaskPriority {
  low,
  medium,
  high,
  critical;

  static TaskPriority parse(Object? value) => TaskPriority.values.firstWhere(
        (p) => p.name == (value is String ? value.toLowerCase() : null),
        orElse: () => TaskPriority.medium,
      );

  String get label => name[0].toUpperCase() + name.substring(1);
}

class ChecklistItem {
  const ChecklistItem({required this.id, required this.title, this.done = false});

  final String id;
  final String title;
  final bool done;

  factory ChecklistItem.fromMap(Map<String, dynamic> map) => ChecklistItem(
        id: readString(map['id']),
        title: readString(map['title']),
        done: readBool(map['done']),
      );

  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'done': done};

  ChecklistItem copyWith({String? title, bool? done}) =>
      ChecklistItem(id: id, title: title ?? this.title, done: done ?? this.done);
}

/// `groups/{groupId}/tasks/{id}`.
class Task {
  const Task({
    required this.id,
    required this.groupId,
    required this.title,
    required this.description,
    required this.priority,
    required this.assigneeIds,
    required this.createdBy,
    this.dueDate,
    this.completed = false,
    this.completedAt,
    this.createdAt,
    this.updatedAt,
    this.checklist = const [],
  });

  final String id;
  final String groupId;
  final String title;
  final String description;
  final TaskPriority priority;
  final DateTime? dueDate;
  final List<String> assigneeIds;
  final String createdBy;
  final bool completed;
  final DateTime? completedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ChecklistItem> checklist;

  bool isAssignedTo(String uid) => assigneeIds.contains(uid);

  bool isOverdue([DateTime? now]) =>
      !completed && dueDate != null && dueDate!.isBefore(now ?? DateTime.now());

  int get checklistDone => checklist.where((c) => c.done).length;

  factory Task.fromMap(String id, Map<String, dynamic> map) => Task(
        id: id,
        groupId: readString(map['groupId']),
        title: readString(map['title'], 'Untitled task'),
        description: readString(map['description']),
        priority: TaskPriority.parse(map['priority']),
        dueDate: readDate(map['dueDate']),
        assigneeIds: readStringList(map['assigneeIds']),
        createdBy: readString(map['createdBy']),
        completed: readBool(map['completed']),
        completedAt: readDate(map['completedAt']),
        createdAt: readDate(map['createdAt']),
        updatedAt: readDate(map['updatedAt']),
        checklist: map['checklist'] is List
            ? (map['checklist'] as List)
                .whereType<Map>()
                .map((m) => ChecklistItem.fromMap(Map<String, dynamic>.from(m)))
                .toList()
            : const [],
      );

  Map<String, dynamic> toCreateMap() => {
        'groupId': groupId,
        'title': title,
        'description': description,
        'priority': priority.name,
        'dueDate': dueDate == null ? null : Timestamp.fromDate(dueDate!),
        'assigneeIds': assigneeIds,
        'createdBy': createdBy,
        'completed': false,
        'completedAt': null,
        'checklist': checklist.map((c) => c.toMap()).toList(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

  /// Full edit by the creator or the group owner. Keeps createdBy, groupId
  /// and createdAt untouched (the rules reject changes to the first two).
  Map<String, dynamic> toUpdateMap() => {
        'title': title,
        'description': description,
        'priority': priority.name,
        'dueDate': dueDate == null ? null : Timestamp.fromDate(dueDate!),
        'assigneeIds': assigneeIds,
        'checklist': checklist.map((c) => c.toMap()).toList(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

  Task copyWith({
    String? title,
    String? description,
    TaskPriority? priority,
    DateTime? dueDate,
    bool clearDueDate = false,
    List<String>? assigneeIds,
    List<ChecklistItem>? checklist,
    bool? completed,
  }) =>
      Task(
        id: id,
        groupId: groupId,
        title: title ?? this.title,
        description: description ?? this.description,
        priority: priority ?? this.priority,
        dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
        assigneeIds: assigneeIds ?? this.assigneeIds,
        createdBy: createdBy,
        completed: completed ?? this.completed,
        completedAt: completedAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        checklist: checklist ?? this.checklist,
      );
}
