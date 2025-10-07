class AdminGroupModel {
  final String id;
  final String groupName;
  final bool isPrivate;
  final DateTime dateCreated;
  final bool isAdmin;

  AdminGroupModel({
    required this.id,
    required this.groupName,
    required this.isPrivate,
    required this.dateCreated,
    required this.isAdmin,
  });

  AdminGroupModel copyWIth([
    String? id,
    String? groupName,
    bool? isPrivate,
    DateTime? dateJoined,
    DateTime? dateCreated,
  ]) {
    return AdminGroupModel(
      id: id ?? this.id,
      groupName: groupName ?? this.groupName,
      isPrivate: isPrivate ?? this.isPrivate,
      dateCreated: dateCreated ?? this.dateCreated,
      isAdmin: isAdmin,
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


