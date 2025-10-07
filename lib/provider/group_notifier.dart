import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/model/group_model.dart';

class GroupNotifier extends Notifier<List<AdminGroupModel>> {
   @override
  List<AdminGroupModel> build() {
   return [];
  }

  void addGroup(AdminGroupModel group){
    if (!state.contains(group)){
      state = [...state, group];
    }
  }

  void removeGroup(AdminGroupModel group){
    state = [...state]..remove(group);
  }

  void deleteAllGroups(AdminGroupModel group){
    state = [];
  }
}

final groupNotifierProvider = NotifierProvider<GroupNotifier, List<AdminGroupModel>>((){
 return GroupNotifier();
});