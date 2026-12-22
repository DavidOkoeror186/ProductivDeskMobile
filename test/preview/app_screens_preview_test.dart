// Renders the signed-in screens with sample data to PNGs for a visual check:
//   flutter test test/preview --update-goldens --run-skipped
@Tags(['preview'])
library;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/account/edit_profile_screen.dart';
import 'package:productiv_mobile/features/account/security_screen.dart';
import 'package:productiv_mobile/features/account/settings_screen.dart';
import 'package:productiv_mobile/features/groups/add_members_screen.dart';
import 'package:productiv_mobile/features/groups/create_group_screen.dart';
import 'package:productiv_mobile/features/groups/group_settings_screen.dart';
import 'package:productiv_mobile/features/groups/group_space_screen.dart';
import 'package:productiv_mobile/features/groups/members_screen.dart';
import 'package:productiv_mobile/features/shell/app_shell.dart';
import 'package:productiv_mobile/features/tasks/all_tasks_screen.dart';
import 'package:productiv_mobile/features/tasks/task_details_screen.dart';
import 'package:productiv_mobile/features/tasks/task_form_screen.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens_preview_test.dart' show loadFonts;

class _FakeUser implements User {
  @override
  String get uid => 'me';
  @override
  String? get email => 'ada@example.com';
  @override
  String? get displayName => 'Ada Obi';
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _now = DateTime.now();
final _today = DateTime(_now.year, _now.month, _now.day, 23, 59);

const _people = [
  AppUser(uid: 'me', displayName: 'Ada Obi'),
  AppUser(uid: 'u2', displayName: 'Tunde Bello'),
  AppUser(uid: 'u3', displayName: 'Grace Kim'),
  AppUser(uid: 'u4', displayName: 'Musa Ali'),
];

final _groups = [
  Group(
    id: 'g1',
    name: 'Final-year project',
    description: 'Thesis prototype, report and defence prep.',
    colorValue: 0xFF24A19C,
    code: 'K7PQ2M',
    ownerId: 'me',
    memberIds: const ['me', 'u2', 'u3', 'u4'],
    createdAt: _now.subtract(const Duration(days: 20)),
    updatedAt: _now.subtract(const Duration(hours: 2)),
  ),
  Group(
    id: 'g2',
    name: 'Design club',
    description: 'Weekly critiques and the spring showcase.',
    colorValue: 0xFF6366F1,
    code: 'H3RT9X',
    ownerId: 'u2',
    memberIds: const ['me', 'u2', 'u3'],
    updatedAt: _now.subtract(const Duration(days: 1)),
  ),
];

final _tasks = [
  Task(
    id: 't1',
    groupId: 'g1',
    title: 'Write the literature review',
    description: 'Cover the five core papers and summarise the gap our app fills.',
    priority: TaskPriority.high,
    assigneeIds: const ['me', 'u3'],
    createdBy: 'me',
    dueDate: _today,
    createdAt: _now.subtract(const Duration(days: 3)),
    checklist: const [
      ChecklistItem(id: 'c1', title: 'Collect sources', done: true),
      ChecklistItem(id: 'c2', title: 'Draft outline', done: true),
      ChecklistItem(id: 'c3', title: 'Write first draft'),
      ChecklistItem(id: 'c4', title: 'Send to supervisor'),
    ],
  ),
  Task(
    id: 't2',
    groupId: 'g2',
    title: 'Prepare showcase poster',
    description: 'A2 poster for the spring showcase.',
    priority: TaskPriority.medium,
    assigneeIds: const ['me', 'u2'],
    createdBy: 'u2',
    dueDate: _today,
    checklist: const [ChecklistItem(id: 'c1', title: 'Pick photos', done: true), ChecklistItem(id: 'c2', title: 'Layout')],
  ),
  Task(
    id: 't3',
    groupId: 'g1',
    title: 'Fix login screen bugs',
    description: '',
    priority: TaskPriority.critical,
    assigneeIds: const ['me'],
    createdBy: 'u4',
    dueDate: _today.subtract(const Duration(days: 2)),
  ),
  Task(
    id: 't4',
    groupId: 'g1',
    title: 'Book the defence room',
    description: '',
    priority: TaskPriority.low,
    assigneeIds: const ['me', 'u4'],
    createdBy: 'me',
    dueDate: _today.add(const Duration(days: 2)),
  ),
  Task(
    id: 't5',
    groupId: 'g1',
    title: 'Set up the Firebase project',
    description: '',
    priority: TaskPriority.medium,
    assigneeIds: const ['me'],
    createdBy: 'me',
    completed: true,
    dueDate: _today.subtract(const Duration(days: 4)),
  ),
];

List<Override> _overrides(SharedPreferences sp) => [
      sharedPreferencesProvider.overrideWithValue(sp),
      authStateProvider.overrideWith((ref) => Stream.value(_FakeUser())),
      currentUidProvider.overrideWithValue('me'),
      currentUserProfileProvider.overrideWith((ref) => Stream.value(_people.first)),
      myGroupsProvider.overrideWith((ref) => Stream.value(_groups)),
      myTasksProvider.overrideWith((ref) => Stream.value(_tasks)),
      groupProvider.overrideWith((ref, id) => Stream.value(_groups.firstWhere((g) => g.id == id))),
      groupTasksProvider.overrideWith(
          (ref, id) => Stream.value(_tasks.where((t) => t.groupId == id).toList())),
      taskProvider.overrideWith((ref, key) => Stream.value(_tasks.firstWhere((t) => t.id == key.taskId))),
      groupMembersProvider.overrideWith((ref, id) async {
        final g = _groups.firstWhere((g) => g.id == id);
        return _people.where((p) => g.memberIds.contains(p.uid)).toList();
      }),
      profilesProvider.overrideWith((ref, key) async {
        final ids = key.split(',');
        return {for (final p in _people) if (ids.contains(p.uid)) p.uid: p};
      }),
    ];

void main() {
  setUpAll(loadFonts);

  final screens = <String, Widget Function()>{
    'home': () => const AppShell(),
    'groups': () => const AppShell(initialIndex: 1),
    'inbox': () => const AppShell(initialIndex: 2),
    'account': () => const AppShell(initialIndex: 3),
    'group_space': () => const GroupSpaceScreen(groupId: 'g1'),
    'group_settings': () => const GroupSettingsScreen(groupId: 'g1'),
    'group_settings_member': () => const GroupSettingsScreen(groupId: 'g2'),
    'members': () => const MembersScreen(groupId: 'g1'),
    'add_members': () => const AddMembersScreen(groupId: 'g2'),
    'create_group': () => const CreateGroupScreen(),
    'task_details': () => const TaskDetailsScreen(groupId: 'g1', taskId: 't1'),
    'new_task': () => const TaskFormScreen(groupId: 'g1'),
    'edit_task': () => TaskFormScreen(existing: _tasks.first),
    'all_tasks': () => const AllTasksScreen(),
    'edit_profile': () => const EditProfileScreen(),
    'settings': () => const SettingsScreen(),
    'security': () => const SecurityScreen(),
  };

  for (final dark in [false, true]) {
    for (final e in screens.entries) {
      testWidgets('${e.key} ${dark ? 'dark' : 'light'}', (tester) async {
        tester.view.physicalSize = const Size(1170, 2532);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        debugDisableShadows = false;
        SharedPreferences.setMockInitialValues({});
        final sp = await SharedPreferences.getInstance();
        await tester.pumpWidget(ProviderScope(
          overrides: _overrides(sp),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, _) => MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: dark ? ThemeMode.dark : ThemeMode.light,
              home: e.value(),
            ),
          ),
        ));
        await tester.pumpAndSettle();
        // Let the members tab / async profile loads finish.
        await tester.pump(const Duration(milliseconds: 50));
        await tester.pumpAndSettle();
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../../build/preview/app_${e.key}_${dark ? 'dark' : 'light'}.png'));
        debugDisableShadows = true;
      });
    }
  }
}
