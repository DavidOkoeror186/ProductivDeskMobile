import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/group.dart';

enum JoinResult { joined, alreadyMember, notFound }

class GroupRepository {
  GroupRepository(this._db, {Random? random}) : _random = random ?? Random.secure();

  final FirebaseFirestore _db;
  final Random _random;

  CollectionReference<Map<String, dynamic>> get _groups => _db.collection('groups');
  CollectionReference<Map<String, dynamic>> get _codes => _db.collection('groupCodes');

  /// Groups the user belongs to (owned or joined), newest first.
  Stream<List<Group>> watchMyGroups(String uid) => _groups
      .where('memberIds', arrayContains: uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => Group.fromMap(d.id, d.data())).toList());

  Stream<Group?> watchGroup(String groupId) => _groups
      .doc(groupId)
      .snapshots()
      .map((s) => s.exists ? Group.fromMap(s.id, s.data()!) : null);

  /// Creates the group and its join-code lookup in one batch. Returns the id.
  Future<String> createGroup({
    required String ownerId,
    required String name,
    required String description,
    required int colorValue,
  }) async {
    final ref = _groups.doc();
    final code = await _unusedCode();
    final group = Group(
      id: ref.id,
      name: name.trim(),
      description: description.trim(),
      colorValue: colorValue,
      code: code,
      ownerId: ownerId,
      memberIds: [ownerId],
    );
    final batch = _db.batch()
      ..set(ref, group.toCreateMap())
      ..set(_codes.doc(code), {'groupId': ref.id});
    await batch.commit();
    return ref.id;
  }

  Future<void> updateGroup(Group group) => _groups.doc(group.id).update(group.toUpdateMap());

  /// The group a code points to, without joining it (for the join preview).
  Future<Group?> previewCode(String rawCode) async {
    final codeSnap = await _codes.doc(normalizeCode(rawCode)).get();
    final groupId = codeSnap.data()?['groupId'];
    if (groupId is! String) return null;
    final groupSnap = await _groups.doc(groupId).get();
    return groupSnap.exists ? Group.fromMap(groupSnap.id, groupSnap.data()!) : null;
  }

  /// Looks up a code and adds the user to that group.
  Future<JoinResult> joinWithCode(String rawCode, String uid) async {
    final code = normalizeCode(rawCode);
    final codeSnap = await _codes.doc(code).get();
    final groupId = codeSnap.data()?['groupId'];
    if (groupId is! String) return JoinResult.notFound;
    final groupSnap = await _groups.doc(groupId).get();
    if (!groupSnap.exists) return JoinResult.notFound;
    if (Group.fromMap(groupSnap.id, groupSnap.data()!).isMember(uid)) {
      return JoinResult.alreadyMember;
    }
    await _groups.doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([uid]),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return JoinResult.joined;
  }

  Future<void> leaveGroup(String groupId, String uid) => _groups.doc(groupId).update({
        'memberIds': FieldValue.arrayRemove([uid]),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  /// Owner only (enforced by rules). Adds people directly, without the code.
  Future<void> addMembers(String groupId, Iterable<String> uids) => _groups.doc(groupId).update({
        'memberIds': FieldValue.arrayUnion(uids.toList()),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  /// Owner only (enforced by rules).
  Future<void> removeMember(String groupId, String memberId) => leaveGroup(groupId, memberId);

  /// Owner only. Deletes the group's tasks, its code and the group itself.
  /// Batches are capped at 500 writes, so tasks are deleted in pages.
  Future<void> deleteGroup(Group group) async {
    final tasks = _groups.doc(group.id).collection('tasks');
    while (true) {
      final page = await tasks.limit(400).get();
      if (page.docs.isEmpty) break;
      final batch = _db.batch();
      for (final d in page.docs) {
        batch.delete(d.reference);
      }
      await batch.commit();
    }
    final batch = _db.batch()..delete(_groups.doc(group.id));
    if (group.code.isNotEmpty) batch.delete(_codes.doc(group.code));
    await batch.commit();
  }

  // ------------------------------------------------------------ join codes

  static const _letters = 'ABCDEFGHJKLMNPQRSTUVWXYZ'; // no I or O
  static const _alphabet = '23456789$_letters'; // no 0 or 1

  /// Six characters, unambiguous (no 0/O, 1/I), shown as "ABC-123".
  String generateCode() =>
      List.generate(6, (_) => _alphabet[_random.nextInt(_alphabet.length)]).join();

  static String normalizeCode(String input) =>
      input.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static String formatCode(String code) =>
      code.length == 6 ? '${code.substring(0, 3)}-${code.substring(3)}' : code;

  Future<String> _unusedCode() async {
    for (var i = 0; i < 5; i++) {
      final code = generateCode();
      if (!(await _codes.doc(code).get()).exists) return code;
    }
    throw StateError('Could not generate a unique group code. Try again.');
  }
}
