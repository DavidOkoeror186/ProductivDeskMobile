
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/model/task_model.dart';

class TaskNotifier extends Notifier<List<TaskModel>> {
  @override
  List<TaskModel> build() {
    return [];
  }

  void addTask(TaskModel task) {
    if (!state.contains(task)) {
      state = [...state, task];
    }
  }

  void removeTask(TaskModel task){
    state = [...state]..remove(task);
  }

  void deleteAllTask(){
    state = [];
  }
}



final taskNotifierProvider = NotifierProvider<TaskNotifier, List<TaskModel>>(() {
  return TaskNotifier();
});

