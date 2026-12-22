import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:productiv_mobile/data/models/firestore_parsing.dart';

/// `groups/{id}`. A single owner; members join with the group code.
class Group {
  const Group({
    required this.id,
    required this.name,
    required this.description,
    required this.colorValue,
    required this.code,
    required this.ownerId,
    required this.memberIds,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final String description;

  /// ARGB colour, e.g. 0xFF24A19C. Tasks in the group inherit it.
  final int colorValue;

  /// Join code, also the id of `groupCodes/{code}`.
  final String code;
  final String ownerId;
  final List<String> memberIds;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  static const defaultColor = 0xFF24A19C;

  bool isOwner(String uid) => ownerId == uid;
  bool isMember(String uid) => memberIds.contains(uid);

  factory Group.fromMap(String id, Map<String, dynamic> map) => Group(
        id: id,
        name: readString(map['name'], 'Untitled group'),
        description: readString(map['description']),
        colorValue: readInt(map['color'], defaultColor),
        code: readString(map['code']),
        ownerId: readString(map['ownerId']),
        memberIds: readStringList(map['memberIds']),
        createdAt: readDate(map['createdAt']),
        updatedAt: readDate(map['updatedAt']),
      );

  /// Map for a new document. The rules require memberIds == [ownerId].
  Map<String, dynamic> toCreateMap() => {
        'name': name,
        'description': description,
        'color': colorValue,
        'code': code,
        'ownerId': ownerId,
        'memberIds': [ownerId],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

  /// Owner-editable fields only. Never touches createdAt, ownerId or members.
  Map<String, dynamic> toUpdateMap() => {
        'name': name,
        'description': description,
        'color': colorValue,
        'updatedAt': FieldValue.serverTimestamp(),
      };

  Group copyWith({String? name, String? description, int? colorValue}) => Group(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        colorValue: colorValue ?? this.colorValue,
        code: code,
        ownerId: ownerId,
        memberIds: memberIds,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
