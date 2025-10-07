import 'dart:core';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/model/task_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


class TodoNotifier extends Notifier<List<TodoModel>> {
  @override
  List<TodoModel> build() {
    return[];
  }

  void addTodo(TodoModel todo){
    if(!state.contains(todo)){
      state = [...state, todo];
    } 
  }

  void deleteTodo(TodoModel todo){
    if(state.contains(todo)){
      state = [...state]..remove(todo);
    }
  }

  void deleteAll(TodoModel todo){
    state = [];
  }

}

final todoNotifierProvider = NotifierProvider<TodoNotifier, List<TodoModel>>(
  (){
    return TodoNotifier();
  }
);

