import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';

class GroupModel {
  final String? id;
  final String groupDescription;
  final String groupName;
  final List<String> members;
  final List<dynamic> admins;
  final bool isPrivate;
  final DateTime? createdAt;
  final int membersCount;
  final Color color;
  final DateTime updatedAt;
  final String createdBy;
  final String groupCode;
  final String groupIconUrl;
  final String groupIconThumbUrl;

  GroupModel({
    this.id,
    required this.groupName,
    required this.groupDescription,
    required this.isPrivate,
     this.createdAt,
    required this.membersCount,
    required this.groupCode,
    required this.color,
    required this.groupIconUrl,
    required this.groupIconThumbUrl,
    this.members = const [],
    this.admins = const [],
    this.createdBy = '',
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  GroupModel copyWith({
    String? id,
    String? groupName,
    String? groupDescription,
    bool? isPrivate,
    DateTime? createdAt,
    int? membersCount,
    Color? color,
    List<String>? admins,
    List<String>? members,
    DateTime? updatedAt,
    String? groupCode,
    String? createdBy,
    String? groupIconUrl,
    String? groupIconThumbUrl,
  }) {
    return GroupModel(
      id: id ?? this.id,
      groupDescription: groupDescription ?? this.groupDescription,
      groupName: groupName ?? this.groupName,
      isPrivate: isPrivate ?? this.isPrivate,
      createdAt: createdAt ?? this.createdAt,
      membersCount: membersCount ?? this.membersCount,
      groupCode: groupCode ?? this.groupCode,
      color: color ?? this.color,
      admins: admins ?? this.admins,
      members: members ?? this.members,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      groupIconUrl: groupIconUrl ?? this.groupIconUrl,
      groupIconThumbUrl: groupIconThumbUrl ?? this.groupIconThumbUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'groupName': groupName,
      'groupDescription': groupDescription,
      'createdAt': Timestamp.fromDate(createdAt!),
      'groupIconUrl': groupIconUrl,
      'groupIconThumbUrl': groupIconThumbUrl,
      'color': color.toARGB32(),
      'membersCount': membersCount,
      'isPrivate': isPrivate,
      'groupCode': groupCode,
      'admins': admins,
      'members': members,
      'updatedAt': Timestamp.fromDate(updatedAt),
      'createdBy': createdBy,
    };
  }

  factory GroupModel.fromMap(String id, Map<String, dynamic> map) {
    return GroupModel(
      id: id,
      groupName: map['groupName'] ?? '',
      groupDescription: map['groupDescription'] ?? '',
      isPrivate: map['isPrivate'] ?? true,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      membersCount: map['membersCount'] ?? 0,
      groupCode: map['groupCode'] ?? '',
      color: Color(map['color'] ?? 0xFFFFFFFF),
      updatedAt: (map['updatedAt'] as Timestamp).toDate(),
      createdBy: map['createdBy'] ?? '',
      admins: List<String>.from(map['admins'] ?? []),
      members: List<String>.from(map['members'] ?? []),
      groupIconUrl: map['groupIconUrl'] ?? '',
      groupIconThumbUrl: map['groupIconThumbUrl'] ?? '',
    );
  }



  
}
