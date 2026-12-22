import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/task.dart';

class TaskRepository {
  TaskRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _tasks(String groupId) =>
      _db.collection('groups').doc(groupId).collection('tasks');

  List<Task> _toTasks(QuerySnapshot<Map<String, dynamic>> s) =>
      s.docs.map((d) => Task.fromMap(d.id, d.data())).toList();

  /// All tasks in a group, newest first.
  Stream<List<Task>> watchGroupTasks(String groupId) => _tasks(groupId)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map(_toTasks);

  Stream<Task?> watchTask(String groupId, String taskId) => _tasks(groupId)
      .doc(taskId)
      .snapshots()
      .map((s) => s.exists ? Task.fromMap(s.id, s.data()!) : null);

  /// Tasks assigned to the user across all groups, soonest due first.
  /// Needs the collection-group index in firestore.indexes.json.
  Stream<List<Task>> watchMyTasks(String uid) => _db
      .collectionGroup('tasks') 
      .where('assigneeIds', arrayContains: uid)
      .orderBy('dueDate')
      .snapshots()
      .map(_toTasks);

  Future<String> createTask(Task task) async {
    final ref = await _tasks(task.groupId).add(task.toCreateMap());
    return ref.id;
  }

  Future<void> updateTask(Task task) => _tasks(task.groupId).doc(task.id).update(task.toUpdateMap());

  Future<void> setCompleted(Task task, bool completed) =>
      _tasks(task.groupId).doc(task.id).update({
        'completed': completed,
        'completedAt': completed ? FieldValue.serverTimestamp() : null,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> setChecklist(Task task, List<ChecklistItem> checklist) =>
      _tasks(task.groupId).doc(task.id).update({
        'checklist': checklist.map((c) => c.toMap()).toList(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> deleteTask(Task task) => _tasks(task.groupId).doc(task.id).delete();
}
