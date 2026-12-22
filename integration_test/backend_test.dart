// End-to-end check against the real Firebase project, run on a simulator:
//   flutter test integration_test/backend_test.dart -d <simulator-id>
// Creates a throwaway account, exercises auth + the deployed security rules,
// then deletes everything it created (group, tasks, profile, Auth user).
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
    // The old home/group screens (rebuilt in tickets 3-4) overflow by a few
    // pixels with the new font. Ignore layout overflow only; anything else fails.
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('RenderFlex overflowed')) return;
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await FirebaseAuth.instance.signOut();
    const password = 'e2e-Passw0rd!';

    // Remove accounts left behind by earlier failed runs:
    //   --dart-define=E2E_CLEANUP=e2e+1@example.com,e2e+2@example.com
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

    // Always delete this run's account, even if an expectation fails.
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

    // Onboarding -> login -> sign-up through the real UI.
    await pumpUntil(tester, find.byType(Onboarding));
    await tester.tap(find.text('Skip'));
    await pumpUntil(tester, find.byType(LoginPage));
    await tester.tap(find.text('Create an account'));
    await pumpUntil(tester, find.text('Create your account'));

    // Let the page transition finish before typing.
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    final fields = find.byType(TextFormField);
    final values = ['E2E', 'Tester', email, password, password];
    for (var i = 0; i < values.length; i++) {
      // Retry until the field really holds the text (first input can be dropped).
      for (var attempt = 0; attempt < 5; attempt++) {
        await tester.enterText(fields.at(i), values[i]);
        await tester.pump(const Duration(milliseconds: 200));
        final field = tester.widget<TextFormField>(fields.at(i));
        if (field.controller?.text == values[i]) break;
      }
    }
    // Close the keyboard so the layout settles before tapping.
    FocusManager.instance.primaryFocus?.unfocus();
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    final createButton = find.widgetWithText(FilledButton, 'Create account');
    // Invoke the button directly: a positional tap is flaky while the
    // keyboard animates away. This runs the same submit code as a real tap.
    tester.widget<FilledButton>(createButton).onPressed!();

    // The gate pops sign-up and shows home without any manual navigation.
    await pumpUntil(tester, find.byType(AppShell));
    expect(find.byType(LoginPage), findsNothing);

    final container = ProviderScope.containerOf(tester.element(find.byType(AppShell)));
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final db = FirebaseFirestore.instance;

    // users/{uid} was written and passes the rules (displayName only).
    // The profile write lands just after the auth state changes, so wait.
    var profile = await db.collection('users').doc(uid).get();
    for (var i = 0; i < 30 && !profile.exists; i++) {
      await tester.pump(const Duration(milliseconds: 500));
      profile = await db.collection('users').doc(uid).get();
    }
    expect(profile.exists, isTrue, reason: 'users/{uid} was never written (rules rejected it?)');
    expect(profile.data()?['displayName'], 'E2E Tester');
    expect(profile.data()!.containsKey('email'), isFalse);

    // Groups: create (batch with code), list mine, join own code.
    final groups = container.read(groupRepositoryProvider);
    final groupId = await groups.createGroup(
        ownerId: uid, name: 'E2E group', description: 'temp', colorValue: 0xFF24A19C);
    final mine = await groups.watchMyGroups(uid).first;
    final group = mine.firstWhere((g) => g.id == groupId);
    expect(group.memberIds, [uid]);
    expect(await groups.joinWithCode(GroupRepository.formatCode(group.code), uid), JoinResult.alreadyMember);
    expect(await groups.joinWithCode('ZZZZZZ', uid), JoinResult.notFound);

    // A non-member may not edit someone else's group name (rules).
    // (Single-user test: verify the owner can, and that ownerId is locked.)
    await groups.updateGroup(group.copyWith(name: 'E2E renamed'));
    await expectLater(
      db.collection('groups').doc(groupId).update({'ownerId': 'someone-else'}),
      throwsA(isA<FirebaseException>().having((e) => e.code, 'code', 'permission-denied')),
    );

    // Tasks: create, group stream, my-tasks collection-group query.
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

    // The collection-group index can take a few minutes after deploy.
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

    // Clean up data while still signed in.
    await groups.deleteGroup(group);
    expect((await db.collection('groups').doc(groupId).get()).exists, isFalse);
    expect((await db.collection('groupCodes').doc(group.code).get()).exists, isFalse);

    // Sign out -> gate shows login; sign back in -> home.
    await container.read(authRepositoryProvider).signOut();
    await pumpUntil(tester, find.byType(LoginPage));
    await container.read(authRepositoryProvider).signIn(email: email, password: password);
    await pumpUntil(tester, find.byType(AppShell));

    // Remove the throwaway account.
    await db.collection('users').doc(uid).delete();
    await FirebaseAuth.instance.currentUser!.delete();
    await pumpUntil(tester, find.byType(LoginPage));
  });
}
