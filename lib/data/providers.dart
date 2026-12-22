import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/data/repositories/task_repository.dart';
import 'package:productiv_mobile/data/repositories/user_repository.dart';

// ----------------------------------------------------------- infrastructure
// Overridden in tests with fakes.
final firebaseAuthProvider = Provider<FirebaseAuth>((_) => FirebaseAuth.instance);
final firestoreProvider = Provider<FirebaseFirestore>((_) => FirebaseFirestore.instance);

final userRepositoryProvider =
    Provider((ref) => UserRepository(ref.watch(firestoreProvider)));
final authRepositoryProvider = Provider((ref) =>
    AuthRepository(ref.watch(firebaseAuthProvider), ref.watch(userRepositoryProvider)));
final groupRepositoryProvider =
    Provider((ref) => GroupRepository(ref.watch(firestoreProvider)));
final taskRepositoryProvider =
    Provider((ref) => TaskRepository(ref.watch(firestoreProvider)));

// ---------------------------------------------------------------------- auth
final authStateProvider = StreamProvider<User?>(
    (ref) => ref.watch(authRepositoryProvider).authStateChanges());

/// The signed-in uid, or null. Data providers below return empty results
/// when signed out, so screens never need to null-check auth themselves.
final currentUidProvider =
    Provider<String?>((ref) => ref.watch(authStateProvider).valueOrNull?.uid);

final currentUserProfileProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(currentUidProvider);
  if (uid == null) return Stream.value(null);
  return ref.watch(userRepositoryProvider).watchUser(uid);
});

// -------------------------------------------------------------------- groups
final myGroupsProvider = StreamProvider<List<Group>>((ref) {
  final uid = ref.watch(currentUidProvider);
  if (uid == null) return Stream.value(const []);
  return ref.watch(groupRepositoryProvider).watchMyGroups(uid);
});

final groupProvider = StreamProvider.family<Group?, String>(
    (ref, groupId) => ref.watch(groupRepositoryProvider).watchGroup(groupId));

/// Public profiles for a set of uids, keyed by uid. The family key is the
/// sorted, comma-joined uid list so equal sets share one fetch.
final profilesProvider = FutureProvider.family<Map<String, AppUser>, String>((ref, key) async {
  final uids = key.isEmpty ? <String>[] : key.split(',');
  final users = await ref.watch(userRepositoryProvider).getUsers(uids);
  return {for (final u in users) u.uid: u};
});

String profilesKey(Iterable<String> uids) => (uids.toSet().toList()..sort()).join(',');

/// Public profiles of a group's members, refreshed when membership changes.
final groupMembersProvider = FutureProvider.family<List<AppUser>, String>((ref, groupId) async {
  final key = ref.watch(groupProvider(groupId).select((g) => profilesKey(g.valueOrNull?.memberIds ?? const [])));
  final map = await ref.watch(profilesProvider(key).future);
  return map.values.toList()..sort((a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));
});

// --------------------------------------------------------------------- tasks
final groupTasksProvider = StreamProvider.family<List<Task>, String>(
    (ref, groupId) => ref.watch(taskRepositoryProvider).watchGroupTasks(groupId));

final taskProvider = StreamProvider.family<Task?, ({String groupId, String taskId})>(
    (ref, key) => ref.watch(taskRepositoryProvider).watchTask(key.groupId, key.taskId));

final myTasksProvider = StreamProvider<List<Task>>((ref) {
  final uid = ref.watch(currentUidProvider);
  if (uid == null) return Stream.value(const []);
  return ref.watch(taskRepositoryProvider).watchMyTasks(uid);
});
