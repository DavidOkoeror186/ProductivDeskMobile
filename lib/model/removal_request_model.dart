class RemovalRequestModel {
  final String userId;
  final String status;
  final String groupId;
  final DateTime requestedAt;

  RemovalRequestModel(
      {required this.userId,
      required this.status,
      required this.requestedAt,
      required this.groupId});

  RemovalRequestModel copyWith(
      {String? userId,
      String? status,
      DateTime? requestedAt, 
      String? groupId}) {
    return RemovalRequestModel(
        userId: userId ?? this.userId,
        status: status ?? this.status,
        requestedAt: requestedAt ?? this.requestedAt,
        groupId: groupId ?? this.groupId);
  }
}
