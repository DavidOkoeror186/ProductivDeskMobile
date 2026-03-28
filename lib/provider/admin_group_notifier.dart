import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/model/group_model.dart';

class AdminGroupNotifier extends Notifier<AsyncValue<List<GroupModel>>> {
  final GroupRepository _repository = GroupRepository();

  @override
  AsyncValue<List<GroupModel>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> loadCreatedGroups(String uid) async {
    state = const AsyncValue.loading();

    try {
      final groups = await _repository.fetchCreatedGroups(uid);
      state = AsyncValue.data(groups);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      print("Error loading created groups: $e");
    }
  }
}

final adminGroupNotifierProvider =
    NotifierProvider<AdminGroupNotifier, AsyncValue<List<GroupModel>>>(
        () => AdminGroupNotifier());
