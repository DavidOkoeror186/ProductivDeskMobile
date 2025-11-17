import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/model/group_model.dart';

class GroupNotifier extends Notifier<List<AdminGroupModel>> {
  @override
  List<AdminGroupModel> build() {
    return [];
  }

  void addGroup(AdminGroupModel group) {
    if (!state.contains(group)) {
      state = [...state, group];
    }
  }

  // void removeGroup(AdminGroupModel group){
  //   state = [...state]..remove(group);
  // }

  void removeGroup(String groupId) {
    state = state.where((group) => group.id != groupId).toList();
  }

  void deleteAllGroups() {
    state = [];
  }

  void updateGroupColor(String groupId, Color newColor) {
    state = [
      for (final group in state)
        if (group.id == groupId) group.copyWith(color: newColor) else group
    ];
  }

  void updateGroupName(String groupId, String newName) {
    state = [
      for (final group in state)
        if (group.id == groupId) group.copyWith(groupName: newName) else group
    ];
  }
}

final groupNotifierProvider =
    NotifierProvider<GroupNotifier, List<AdminGroupModel>>(() {
  return GroupNotifier();
});
