import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:productiv_mobile/enums/join_group-result.dart';
import 'package:productiv_mobile/model/group_model.dart';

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

  Future<JoinGroupResult> joinGroup(String groupId, String uid) async {
    try {
      final docRef = _db.collection('groups').doc(groupId);
      return await _db.runTransaction((tx) async {
        final snap = await tx.get(docRef);
        final members = List<String>.from(snap.data()?['members'] ?? []);

        if (members.contains(uid)) {
          return JoinGroupResult.alreadyMember;
        }
        tx.update(docRef, {
          'members': FieldValue.arrayUnion([uid]),
          'membersCount': FieldValue.increment(1),
        });
        return JoinGroupResult.success;
      });
    } catch (e) {
      return JoinGroupResult.failure;
    }
  }

  Future<bool> isMember(String uid) async {
    try {
      final query = await _db
          .collection('groups')
          .where('members', arrayContains: uid)
          .get();
      if (query.docs.isEmpty) {
        return false;
      }
      return true;
    } catch (e) {
      throw Exception('Error checking membership : $e');
    }
  }

  // Future<void> requestRemoval(StringgoupId, String uid) async {
  //   try {
  //     final docRef = _db.collection('groups').doc(groupId);
  //     await docRef.update({
  //       'removalRequests': FieldValue.arrayUnion([uid]),
  //     });
  //   } catch (e) {
  //     print('Error requesting removal: $e');
  //   }
  // }

  Future<void> requestRemoval(String groupId, String uid) async {
    try {
      await _db
          .collection('groups')
          .doc(groupId)
          .collection('removalRequests')
          .doc(uid)
          .set({
        'userId': uid,
        'requestedAt': FieldValue.serverTimestamp(),
        'status': 'pending'
      });
    } catch (e) {
      print('Error requesting removal: $e');
    }
  }

  Future<void> approveRemovalRequest(String groupId, String uid) async {
    try {
      await _db
          .collection('groups')
          .doc(groupId)
          .collection('removalRequests')
          .doc(uid)
          .update({'status': 'appoved'});

      await _db.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayRemove([uid]),
      });
    } catch (e) {
      print('Error approving request: $e');
    }
  }

  Future<void> withdrawRemovalRequest(String groupId, String uid) async {
    try {
      await _db
          .collection('groups')
          .doc(groupId)
          .collection('removalRequests')
          .doc(uid)
          .delete();
    } catch (e) {
      print('Error canceling removal request: $e');
    }
  }

  Future<bool> hasPendingRemovalRequests(String groupId) async {
    try {
      final s = await _db
          .collection('groups')
          .doc(groupId)
          .collection('removalRequests')
          .where("status", isEqualTo: "pending")
          .get();
      if (s.docs.isEmpty) {
        print("No pending removal requests found");
      }
      return s.docs.isNotEmpty;
    } catch (e) {
      print('Error checking request sent: $e');
      rethrow;
    }
  }



  Future<List<String>> fetchRequesterIds(String groupId) async {
    try {
      final query = await _db
          .collection('groups')
          .doc(groupId)
          .collection('removalRequests')
          .where('status', isEqualTo: 'pending')
          .orderBy('requestedAt', descending: true)
          .limit(50)
          .get();

      return query.docs.map((doc) => doc['userId'] as String).toList();
    } catch (e) {
      rethrow;
    }
  }
}
