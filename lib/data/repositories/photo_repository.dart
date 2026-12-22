import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:productiv_mobile/data/repositories/user_repository.dart';

class PhotoRepository {
  PhotoRepository(this._storage, this._auth, this._users);

  final FirebaseStorage _storage;
  final FirebaseAuth _auth;
  final UserRepository _users;

  Reference _avatarRef(String uid) => _storage.ref('avatars/$uid/avatar.jpg');

  Future<void> uploadAvatar(Uint8List bytes) async {
    final user = _auth.currentUser!;
    final ref = _avatarRef(user.uid);
    await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg', cacheControl: 'public, max-age=3600'));
    final url = await ref.getDownloadURL();
    await _users.setPhotoUrl(user.uid, url);
    await user.updatePhotoURL(url);
  }

  Future<void> removeAvatar() async {
    final user = _auth.currentUser!;
    try {
      await _avatarRef(user.uid).delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') rethrow;
    }
    await _users.setPhotoUrl(user.uid, null);
    await user.updatePhotoURL(null);
  }
}
