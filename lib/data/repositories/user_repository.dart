import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/app_user.dart';

class UserRepository {
  UserRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _users => _db.collection('users');

  Future<void> createProfile(String uid, String displayName) =>
      _users.doc(uid).set(AppUser(uid: uid, displayName: displayName).toCreateMap());

  Future<void> updateDisplayName(String uid, String displayName) =>
      _users.doc(uid).update({'displayName': displayName, 'updatedAt': FieldValue.serverTimestamp()});

  Future<void> setPhotoUrl(String uid, String? url) => _users.doc(uid).update({
        'photoUrl': url ?? FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Stream<AppUser?> watchUser(String uid) =>
      _users.doc(uid).snapshots().map((s) => s.exists ? AppUser.fromMap(s.id, s.data()!) : null);

  Future<List<AppUser>> getUsers(List<String> uids) async {
    if (uids.isEmpty) return const [];
    final result = <AppUser>[];
    for (var i = 0; i < uids.length; i += 30) {
      final chunk = uids.sublist(i, i + 30 > uids.length ? uids.length : i + 30);
      final snap = await _users.where(FieldPath.documentId, whereIn: chunk).get();
      result.addAll(snap.docs.map((d) => AppUser.fromMap(d.id, d.data())));
    }
    return result;
  }
}
