import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/model/group_model.dart';

class MemberGroupNotifier extends Notifier<AsyncValue<List<GroupModel>>> {
  final GroupRepository _repository = GroupRepository();

  @override
  AsyncValue<List<GroupModel>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> loadJoinedGroups(String uid) async {
    state = const AsyncValue.loading();

    try {
      final groups = await _repository.fetchJoinedGroups(uid);
      state = AsyncValue.data(groups);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      print("Error loading joined groups: $e");
    }
  }
}

final memberGroupNotifierProvider =
    NotifierProvider<MemberGroupNotifier, AsyncValue<List<GroupModel>>>(
        () => MemberGroupNotifier());
