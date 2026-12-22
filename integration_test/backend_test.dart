import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:productiv_mobile/app.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/auth/login/login.dart';
import 'package:productiv_mobile/features/auth/onboarding/onboarding.dart';
import 'package:productiv_mobile/features/shell/app_shell.dart';
import 'package:productiv_mobile/firebase_options.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpUntil(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 60)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 250));
    if (finder.evaluate().isNotEmpty) return;
  }
  final visible = find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>();
  final snacks = find.byType(SnackBar, skipOffstage: false).evaluate().length;
  fail('Timed out waiting for $finder. Signed in: ${FirebaseAuth.instance.currentUser?.email}. '
      'Snackbars: $snacks. AppShell offstage: ${find.byType(AppShell, skipOffstage: false).evaluate().length}. '
      'Visible text: ${visible.join(' | ')}');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('sign up, rules, groups, tasks, sign out/in, clean up', (tester) async {
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('RenderFlex overflowed')) return;
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await FirebaseAuth.instance.signOut();
    const password = 'e2e-Passw0rd!';

    for (final leftover in const String.fromEnvironment('E2E_CLEANUP').split(',').where((e) => e.isNotEmpty)) {
      try {
        final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(email: leftover, password: password);
        await FirebaseFirestore.instance.collection('users').doc(cred.user!.uid).delete();
        await cred.user!.delete();
        debugPrint('E2E cleanup: deleted $leftover');
      } on FirebaseException catch (e) {
        debugPrint('E2E cleanup: $leftover -> ${e.code}');
      }
    }

    addTearDown(() async {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      try {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
      } on FirebaseException catch (_) {}
      await user.delete();
      debugPrint('E2E teardown: deleted ${user.email}');
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    final stamp = DateTime.now().millisecondsSinceEpoch;
    final email = 'e2e+$stamp@example.com';

    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const MainApp(),
    ));

    await pumpUntil(tester, find.byType(Onboarding));
    await tester.tap(find.text('Skip'));
    await pumpUntil(tester, find.byType(LoginPage));
    await tester.tap(find.text('Create an account'));
    await pumpUntil(tester, find.text('Create your account'));

    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    final fields = find.byType(TextFormField);
    final values = ['E2E', 'Tester', email, password, password];
    for (var i = 0; i < values.length; i++) {
      for (var attempt = 0; attempt < 5; attempt++) {
        await tester.enterText(fields.at(i), values[i]);
        await tester.pump(const Duration(milliseconds: 200));
        final field = tester.widget<TextFormField>(fields.at(i));
        if (field.controller?.text == values[i]) break;
      }
    }
    FocusManager.instance.primaryFocus?.unfocus();
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    final createButton = find.widgetWithText(FilledButton, 'Create account');
    tester.widget<FilledButton>(createButton).onPressed!();

    await pumpUntil(tester, find.byType(AppShell));
    expect(find.byType(LoginPage), findsNothing);

    final container = ProviderScope.containerOf(tester.element(find.byType(AppShell)));
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final db = FirebaseFirestore.instance;

    var profile = await db.collection('users').doc(uid).get();
    for (var i = 0; i < 30 && !profile.exists; i++) {
      await tester.pump(const Duration(milliseconds: 500));
      profile = await db.collection('users').doc(uid).get();
    }
    expect(profile.exists, isTrue, reason: 'users/{uid} was never written (rules rejected it?)');
    expect(profile.data()?['displayName'], 'E2E Tester');
    expect(profile.data()!.containsKey('email'), isFalse);

    final groups = container.read(groupRepositoryProvider);
    final groupId =
        await groups.createGroup(ownerId: uid, name: 'E2E group', description: 'temp', colorValue: 0xFF24A19C);
    final mine = await groups.watchMyGroups(uid).first;
    final group = mine.firstWhere((g) => g.id == groupId);
    expect(group.memberIds, [uid]);
    expect(await groups.joinWithCode(GroupRepository.formatCode(group.code), uid), JoinResult.alreadyMember);
    expect(await groups.joinWithCode('ZZZZZZ', uid), JoinResult.notFound);

    await groups.updateGroup(group.copyWith(name: 'E2E renamed'));
    await expectLater(
      db.collection('groups').doc(groupId).update({'ownerId': 'someone-else'}),
      throwsA(isA<FirebaseException>().having((e) => e.code, 'code', 'permission-denied')),
    );

    final tasks = container.read(taskRepositoryProvider);
    final taskId = await tasks.createTask(Task(
      id: '',
      groupId: groupId,
      title: 'E2E task',
      description: '',
      priority: TaskPriority.high,
      dueDate: DateTime.now().add(const Duration(days: 1)),
      assigneeIds: [uid],
      createdBy: uid,
    ));
    final groupTasks = await tasks.watchGroupTasks(groupId).firstWhere((l) => l.isNotEmpty);
    expect(groupTasks.single.id, taskId);

    List<Task>? myTasks;
    for (var i = 0; i < 24 && myTasks == null; i++) {
      try {
        myTasks = await tasks.watchMyTasks(uid).first;
      } on FirebaseException catch (e) {
        if (e.code != 'failed-precondition') rethrow;
        await Future<void>.delayed(const Duration(seconds: 10));
      }
    }
    expect(myTasks?.map((t) => t.id), contains(taskId));

    await tasks.setCompleted(groupTasks.single, true);
    final done = await tasks.watchTask(groupId, taskId).firstWhere((t) => t?.completed == true);
    expect(done!.completedAt, isNotNull);

    await groups.deleteGroup(group);
    expect((await db.collection('groups').doc(groupId).get()).exists, isFalse);
    expect((await db.collection('groupCodes').doc(group.code).get()).exists, isFalse);

    await container.read(authRepositoryProvider).signOut();
    await pumpUntil(tester, find.byType(LoginPage));
    await container.read(authRepositoryProvider).signIn(email: email, password: password);
    await pumpUntil(tester, find.byType(AppShell));

    await db.collection('users').doc(uid).delete();
    await FirebaseAuth.instance.currentUser!.delete();
    await pumpUntil(tester, find.byType(LoginPage));
  });
}
