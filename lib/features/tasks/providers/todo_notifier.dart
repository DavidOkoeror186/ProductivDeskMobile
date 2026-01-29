import 'dart:core';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class TodoNotifier extends Notifier<List<TodoModel>> {
  final Set<String> completedTodos = {};

  @override
  List<TodoModel> build() {
    return [];
  }

  void addTodo(TodoModel todo) {
    if (!state.contains(todo)) {
      state = [...state, todo];
    }
  }

  void deleteTodo(TodoModel todo) {
    if (state.contains(todo)) {
      state = [...state]..remove(todo);
    }
  }

  void deleteAll() {
    state = [];
  }

  void addToCompleted(String todoId) {
    if (state.any((todo) => todo.id == todoId)) {
      completedTodos.add(todoId);
    }
  }

  void removeFromCompleted(String todoId) {
    completedTodos.remove(todoId);
  }

  int getCompletedTodoCount() {
    return completedTodos.length;
  }
}

final todoNotifierProvider =
    NotifierProvider<TodoNotifier, List<TodoModel>>(() {
  return TodoNotifier();
});
