import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:productiv_mobile/model/group_model.dart';
import 'package:productiv_mobile/utils/helpers.dart';

class GroupRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String generateGroupId() {
    return _db.collection('groups').doc().id;
  }

  Future<void> createGroup(GroupModel group) async {
    debugPrint("Creating group with ID: ${group.id}");
    try {
      await _db.collection('groups').doc(group.id).set(group.toMap());
      print("Group created successfully with ID: ${group.id}");
    } catch (e) {
      print("Error creating group: $e");
    }
  }

  Future<void> deleteGroup(String groupId) async {
    try {
      await _db.collection('groups').doc(groupId).delete();
      print("Group deleted successfully with ID: $groupId");
    } catch (e) {
      print("Error deleting group: $e");
    }
  }

  Future<void> updateGroup(GroupModel group) async {
    try {
      await _db.collection('groups').doc(group.id).update(group.toMap());
      print("Group updated successfully with ID: ${group.id}");
    } catch (e) {
      print("Error updating group: $e");
    }
  }

  Future<void> updateGroupField(
      String? groupId, Map<String, dynamic> fields) async {
    try {
      await _db.collection("groups").doc(groupId).update(fields);
    } catch (e) {
      print('Error updating group: $e');
    }
  }

  void deleteAllGroups() async {
    try {
      final snapshots = await _db.collection("groups").get();
      final batch = _db.batch();
      for (final doc in snapshots.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e, st) {
      print("Error deleting all groups: $e $st");
    }
  }

  Future<List<GroupModel>> fetchCreatedGroups(String uid) async {
    final query = await _db
        .collection('groups')
        .where('admins', arrayContains: uid)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .get();

    return query.docs.map((doc) {
      return GroupModel.fromMap(
        doc.id,
        doc.data(),
      );
    }).toList();
  }

  Future<List<GroupModel>> fetchJoinedGroups(String uid) async {
    final query = await _db
        .collection('groups')
        .where('members', arrayContains: uid)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .get();

    return query.docs.map((doc) {
      return GroupModel.fromMap(doc.id, doc.data());
    }).toList();
  }

  Future<DocumentSnapshot?> findGroupByCode(String code) async {
    final query = await _db
        .collection('groups')
        .where('groupCode', isEqualTo: code.trim())
        .limit(1)
        .get();
    if (query.docs.isEmpty) {
      return null;
    }
    return query.docs.first;
  }

  Future<void> joinGroup(String groupId, String uid) async {
    final doc = await _db.collection('groups').doc(groupId).get();
    final List members = doc.data()?['members'];
    if (members.contains(uid)) {
      return;
    }
    try {
      await _db.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayUnion([uid]),
        'membersCount': FieldValue.increment(1),
      });
      print("User $uid joined group $groupId successfully.");
      return;
    } catch (e) {
      print("Error joining group: $e");
      rethrow;
    }
  }
}
