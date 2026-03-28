import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/model/removal_request_model.dart';

class RemovalRequestNotifier
    extends Notifier<AsyncValue<List<RemovalRequestModel>>> {
  final GroupRepository _repository = GroupRepository();
  @override
  AsyncValue<List<RemovalRequestModel>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> addRequest(RemovalRequestModel request) async {
    final requests = state.valueOrNull ?? [];
    final updatedRequests = [...requests, request];
    try {
      state = const AsyncValue.loading();
      await _repository.requestRemoval(request.groupId, request.userId);
      print('request added');
      print('${updatedRequests.length}');
      state = AsyncValue.data(updatedRequests);
    } catch (e) {
      throw Exception('Error adding request : $e');
    }
  }

  Future<void> approveRequests(String groupId, String uid) async {
    final updatedRequests = state.value!.where((r) => r.userId != uid).toList();
    try {
      state = const AsyncValue.loading();
      await _repository.approveRemovalRequest(groupId, uid);
      state = AsyncValue.data(updatedRequests);
    } catch (e) {
      throw Exception('Error removing members: $e');
    }
  }
}

final removalRequestNotifierProvider = NotifierProvider<RemovalRequestNotifier,
    AsyncValue<List<RemovalRequestModel>>>(() => RemovalRequestNotifier());
