import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/task_repository.dart';

class TaskNotifier extends Notifier<List<TaskModel>> {
  final TaskRepository _repository = TaskRepository();

  @override
  List<TaskModel> build() {
    // Load tasks automatically when provider initializes
    // Future.microtask(() => loadTasks(groupId));
    return [];
  }

  // Future<void> loadTasks(String groupId) async {
  //   try {
  //     final tasks = await _repository.fetchTasks(groupId);
  //     state = tasks;
  //   } catch (e) {
  //     print('Error loading tasks: $e');
  //     state = [];
  //   }
  // }

  Future<void> addTask(TaskModel task) async {
    await _repository.createTask(task, task.groupId!);
    print('task groupID : ${task.groupId}');
    state = [...state, task];
  }

  Future<void> updateTask(TaskModel updatedTask, String groupId) async {
    await _repository.updateTask(updatedTask, groupId);
    state = [
      for (final t in state)
        if (t.id == updatedTask.id) updatedTask else t
    ];
  }

  Future<void> updateTaskField(
      String taskId, String groupId, Map<String, dynamic> fields) async {
    print("Updating Firestore with fields: $fields");
    await _repository.updateTaskField(taskId, groupId, fields);
    final now = DateTime.now();
    state = [
      for (final t in state)
        if (t.id == taskId)
          t.copyWith(
            title: fields['title'] as String? ?? t.title,
            description: fields['description'] as String? ?? t.description,
            color: fields['color'] as Color? ?? t.color,
            startDate: fields['startDate'] as DateTime? ?? t.startDate,
            endDate: fields['endDate'] as DateTime? ?? t.endDate,
            updatedAt: now,
            completed: fields['completed'] as bool? ?? t.completed,
            completedAt: fields['completed'] as bool? ?? t.completed
                ? now
                : t.completedAt,
            priority: fields['priority'] as String? ?? t.priority,
          )
        else
          t
    ];
  }

  Future<void> deleteTask(TaskModel task, String groupId) async {
    await _repository.deleteTask(task.id!, groupId);
    state = state.where((t) => t.id != task.id).toList();
  }

  Future<void> deleteAllTask(String groupId) async {
    for (var task in state) {
      await _repository.deleteTask(task.id!, groupId);
    }
    state = [];
  }
}

  final taskNotifierProvider =
      NotifierProvider<TaskNotifier, List<TaskModel>>(() {
    return TaskNotifier();
  });
