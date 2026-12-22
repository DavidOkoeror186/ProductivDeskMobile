import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/firestore_parsing.dart';

class AppUser {
  const AppUser({required this.uid, required this.displayName, this.photoUrl, this.createdAt});

  final String uid;
  final String displayName;
  final String? photoUrl;
  final DateTime? createdAt;

  factory AppUser.fromMap(String uid, Map<String, dynamic> map) => AppUser(
        uid: uid,
        displayName: readString(map['displayName'], 'Unknown'),
        photoUrl: map['photoUrl'] is String && (map['photoUrl'] as String).isNotEmpty ? map['photoUrl'] as String : null,
        createdAt: readDate(map['createdAt']),
      );

  Map<String, dynamic> toCreateMap() => {
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      };

  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
