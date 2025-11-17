import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/model/profile_model.dart';

class ProfileNotifier extends Notifier<List<ProfileModel>> {
  @override
  List<ProfileModel> build() {
    return [];
  }

  void addProfile(ProfileModel profile) {
    state = [...state, profile];
  }
}

final profileNotifierProvider =
    NotifierProvider<ProfileNotifier, List<ProfileModel>>(() {
  return ProfileNotifier();
});
