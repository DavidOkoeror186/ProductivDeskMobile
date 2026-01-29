import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';

class TaskRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String generateTaskId() {
    return _db.collection('tasks').doc().id;
  }

  Future<void> createTask(TaskModel task, String groupId) async {
    try {
      await _db.collection('groups').doc(groupId).collection('tasks').doc(task.id).set(task.toMap());
    } catch (e) {
      print('Error creating task: $e');
      
    }
  }    

  Future<void> updateTask(TaskModel task, String groupId) async {
    try {
      await _db.collection('groups').doc(groupId).collection('tasks').doc(task.id).update(task.toMap());
    } catch (e) {
      throw Exception('Error updating task: $e');
    }
  }

  Future<void> updateTaskField(String taskId, String groupId, Map<String, dynamic> fields) async {
    try {
      print('Updating task $taskId with fields: $fields');
      await _db.collection('groups').doc(groupId).collection('tasks').doc(taskId).update(fields);
    } catch (e) {
      throw Exception('Update failed: $e');
    }
  }

  Future<void> deleteTask(String id, String groupId) async {
    try {
      await _db.collection('groups').doc(groupId).collection('tasks').doc(id).delete();
    } catch (e) {
      throw Exception('Error deleting task: $e');
    }
  }


  Future<List<TaskModel>> fetchTasks(String groupId) async {
    try {
      final snapshot = await _db.collection('groups').doc(groupId).collection('tasks').get();
      return snapshot.docs
          .map((doc) => TaskModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      throw Exception("Error fetching tasks: $e");
    }
  }
}
