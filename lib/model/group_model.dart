import 'dart:io';
import 'dart:ui';


class AdminGroupModel {
  final String id;
  final String groupName;
  final bool isPrivate;
  final DateTime dateCreated;
  final bool isAdmin;
  final File groupIcon;
  final int members;
  final Color?color;

  AdminGroupModel({
    required this.id,
    required this.groupName,
    required this.isPrivate,
    required this.dateCreated,
    required this.isAdmin,
    required this.groupIcon,
    required this.members,
    required this.color,
    
  });

  AdminGroupModel copyWith({
    String? id,
    String? groupName,
    bool? isPrivate,
    DateTime? dateJoined,
    DateTime? dateCreated,
    File? groupIcon,
    int? members,
    Color? color,
  }) {
    return AdminGroupModel(
      id: id ?? this.id,
      groupName: groupName ?? this.groupName,
      isPrivate: isPrivate ?? this.isPrivate,
      dateCreated: dateCreated ?? this.dateCreated,
      groupIcon: groupIcon ?? this.groupIcon,
      isAdmin: isAdmin,
      members: members ?? this.members,
      color: color ?? this.color
    );
  }

}


class MemberGroupModel {
  final String id;
  final String groupName;
  final bool isPrivate;
  final DateTime dateCreated;
  final DateTime dateJoined;
  final bool isAdmin;

  MemberGroupModel({
    required this.id,
    required this.groupName,
    required this.isPrivate,
    required this.dateCreated,
    required this.dateJoined,
    required this.isAdmin,
  });

  MemberGroupModel copyWIth([
    String? id,
    String? groupName,
    bool? isPrivate,
    DateTime? dateJoined,
    DateTime? dateCreated,

  ]) {
    return MemberGroupModel(
      id: id ?? this.id,
      groupName: groupName ?? this.groupName,
      isPrivate: isPrivate ?? this.isPrivate,
      dateCreated: dateCreated ?? this.dateCreated,
      dateJoined: dateJoined ?? this.dateJoined, isAdmin: isAdmin,

   );
  }

}


