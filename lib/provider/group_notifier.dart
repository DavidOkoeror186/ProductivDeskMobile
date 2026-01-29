import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/features/tasks/data/repositories/group_repository.dart';
import 'package:productiv_mobile/model/group_model.dart';

class GroupNotifier extends Notifier<AsyncValue<List<GroupModel>>> {
  final GroupRepository _repository = GroupRepository();
  @override
  AsyncValue<List<GroupModel>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> addGroup(GroupModel group) async {
    final currentGroup = state.valueOrNull ?? [];
    final updatedGroup = [...currentGroup, group];
    try {
      state = const AsyncValue.loading();
      await _repository.createGroup(group);
      state = AsyncValue.data(updatedGroup);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      print("Error adding group: $e");
    }
  }

  // void removeGroup(AdminGroupModel group){
  //   state = [...state]..remove(group);
  // }

  void removeGroup(String groupId) async {
    state = const AsyncValue.loading();
    await _repository.deleteGroup(groupId);
    state = AsyncValue.data(
        state.value!.where((group) => group.id != groupId).toList());
  }

  void deleteAllGroups() {
    state = const AsyncValue.loading();

    _repository.deleteAllGroups();
    state = const AsyncValue.data([]);
  }

  void updateGroupColor(String groupId, Color newColor) async {
    final updatedColor = state.value!.map((group) {
      if (group.id == groupId) {
        return group.copyWith(color: newColor);
      } else {
        return group;
      }
    }).toList();
    state = AsyncValue.data(updatedColor);

    try {
      await _repository.updateGroupField(groupId, {"color": newColor.value});
    } catch (e, st) {
      print("Error updating group color: $e");
      AsyncValue.error(e, st);
    }
  }

  void updateGroupName(String groupId, String newName) async {
    final updatedName = state.value!.map((group) {
      if (group.id == groupId) {
        return group.copyWith(groupName: newName);
      } else {
        return group;
      }
    }).toList();

    state = AsyncValue.data(updatedName);

    try {
      await _repository.updateGroupField(groupId, {"groupName": newName});
    } catch (e, st) {
      AsyncValue.error(e, st);
      print("Error updating group name: $e");
    }
  }

  Future<void> loadCreatedGroups(String uid) async {
    state = const AsyncValue.loading();
    try {
      final groups = await _repository.fetchCreatedGroups(uid);
      state = AsyncValue.data(groups);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> loadJoinedGroups(String uid) async {
    state = const AsyncValue.loading();
    try {
      final groups = await _repository.fetchJoinedGroups(uid);
      state = AsyncValue.data(groups);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

Future<void> joinGroup(String uid, GroupModel newGroup) async {
  final current = state.valueOrNull ?? [];  
  state = const AsyncValue.loading();

  try {
    await _repository.joinGroup(newGroup.id!, uid);
    state = AsyncValue.data([...current, newGroup]);
  } catch (e, st) {
    state = AsyncValue.error(e, st);
  }
}

}

final groupNotifierProvider =
    NotifierProvider<GroupNotifier, AsyncValue<List<GroupModel>>>(() {
  return GroupNotifier();
});
