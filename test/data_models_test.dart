import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';

void main() {
  group('Task', () {
    final due = DateTime(2026, 12, 24, 17);

    Task sample() => Task(
          id: 't1',
          groupId: 'g1',
          title: 'Write intro',
          description: 'First draft',
          priority: TaskPriority.high,
          dueDate: due,
          assigneeIds: const ['u1', 'u2'],
          createdBy: 'u1',
          checklist: const [
            ChecklistItem(id: 'c1', title: 'Outline', done: true),
            ChecklistItem(id: 'c2', title: 'Draft'),
          ],
        );

    test('toCreateMap -> fromMap round-trips the editable fields', () {
      final map = sample().toCreateMap();
      // Server timestamps are sentinels on write; simulate what comes back.
      map['createdAt'] = Timestamp.fromDate(DateTime(2026, 12, 1));
      map['updatedAt'] = Timestamp.fromDate(DateTime(2026, 12, 1));
      final back = Task.fromMap('t1', map);

      expect(back.title, 'Write intro');
      expect(back.priority, TaskPriority.high);
      expect(back.dueDate, due);
      expect(back.assigneeIds, ['u1', 'u2']);
      expect(back.createdBy, 'u1');
      expect(back.groupId, 'g1');
      expect(back.completed, isFalse);
      expect(back.checklist.map((c) => c.done), [true, false]);
      expect(back.checklistDone, 1);
      expect(back.createdAt, DateTime(2026, 12, 1));
    });

    test('toUpdateMap never touches createdBy, groupId, createdAt or completion', () {
      final keys = sample().toUpdateMap().keys;
      expect(keys, isNot(contains('createdBy')));
      expect(keys, isNot(contains('groupId')));
      expect(keys, isNot(contains('createdAt')));
      expect(keys, isNot(contains('completed')));
      // ...but keeps the fields the old edit screen dropped.
      expect(keys, containsAll(['priority', 'assigneeIds', 'dueDate', 'checklist']));
    });

    test('fromMap survives missing and wrongly typed fields', () {
      final t = Task.fromMap('x', {
        'title': 42,
        'priority': 'URGENT',
        'dueDate': null,
        'assigneeIds': ['u1', 7, null],
        'createdAt': null, // pending server timestamp
        'checklist': ['bad', {'id': 'c', 'title': 'ok'}],
      });
      expect(t.title, 'Untitled task');
      expect(t.priority, TaskPriority.medium);
      expect(t.dueDate, isNull);
      expect(t.assigneeIds, ['u1']);
      expect(t.createdAt, isNull);
      expect(t.checklist.single.title, 'ok');
    });

    test('isOverdue only for open tasks past their due date', () {
      final now = DateTime(2026, 12, 25);
      expect(sample().isOverdue(now), isTrue);
      expect(sample().copyWith(completed: true).isOverdue(now), isFalse);
      expect(sample().copyWith(clearDueDate: true).isOverdue(now), isFalse);
    });
  });

  group('Group', () {
    test('create map makes the owner the only member', () {
      const g = Group(
        id: 'g1',
        name: 'Capstone',
        description: '',
        colorValue: 0xFF24A19C,
        code: 'K7P4QX',
        ownerId: 'u1',
        memberIds: ['u1', 'u2'],
      );
      final map = g.toCreateMap();
      expect(map['memberIds'], ['u1']);
      expect(map['ownerId'], 'u1');
      expect(g.toUpdateMap().keys, isNot(contains('memberIds')));
      expect(g.toUpdateMap().keys, isNot(contains('ownerId')));
      expect(g.toUpdateMap().keys, isNot(contains('createdAt')));
    });

    test('fromMap defaults', () {
      final g = Group.fromMap('g', const {});
      expect(g.name, 'Untitled group');
      expect(g.colorValue, Group.defaultColor);
      expect(g.memberIds, isEmpty);
    });
  });

  group('AppUser', () {
    test('initials', () {
      expect(const AppUser(uid: 'a', displayName: 'david').initials, 'D');
      expect(const AppUser(uid: 'a', displayName: 'Ada  Lovelace').initials, 'AL');
      expect(const AppUser(uid: 'a', displayName: 'Ada King Lovelace').initials, 'AL');
      expect(const AppUser(uid: 'a', displayName: '  ').initials, '?');
    });
  });

  group('group codes', () {
    test('generated codes are 6 unambiguous characters', () {
      final repo = GroupRepository(FakeFirestorePlaceholder.instance);
      for (var i = 0; i < 200; i++) {
        final code = repo.generateCode();
        expect(code, matches(RegExp(r'^[2-9A-HJ-NP-Z]{6}$')));
      }
    });

    test('normalize and format', () {
      expect(GroupRepository.normalizeCode(' k7p-4qx '), 'K7P4QX');
      expect(GroupRepository.formatCode('K7P4QX'), 'K7P-4QX');
    });
  });

  test('auth error messages are friendly', () {
    expect(AuthRepository.messageFor('invalid-credential'), 'Email or password is incorrect.');
    expect(AuthRepository.messageFor('email-already-in-use'), contains('already exists'));
    expect(AuthRepository.messageFor('weird'), contains('weird'));
  });
}

/// generateCode() doesn't touch Firestore, so any instance works; this
/// avoids initialising Firebase in a unit test.
class FakeFirestorePlaceholder implements FirebaseFirestore {
  FakeFirestorePlaceholder._();
  static final instance = FakeFirestorePlaceholder._();
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}
