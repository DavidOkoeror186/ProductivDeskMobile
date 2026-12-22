import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/firestore_parsing.dart';

/// Public profile stored at `users/{uid}`. Readable by any signed-in user,
/// so it holds only what teammates need to see. Email stays in Firebase Auth.
class AppUser {
  const AppUser({required this.uid, required this.displayName, this.createdAt});

  final String uid;
  final String displayName;
  final DateTime? createdAt;

  factory AppUser.fromMap(String uid, Map<String, dynamic> map) => AppUser(
        uid: uid,
        displayName: readString(map['displayName'], 'Unknown'),
        createdAt: readDate(map['createdAt']),
      );

  Map<String, dynamic> toCreateMap() => {
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      };

  /// Initials for avatars: up to two letters, uppercase.
  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
