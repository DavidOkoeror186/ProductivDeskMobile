import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:productiv_mobile/features/tasks/data/models/task_model.dart';
import 'package:productiv_mobile/utils/helpers.dart';

// Ticket 1 smoke tests: pure-Dart checks that need no Firebase or device.
// Ticket 2 replaces the models and adds proper round-trip tests.
void main() {
  group('helpers', () {
    test('getInitials takes up to three initials', () {
      expect(getInitials('david'), 'D');
      expect(getInitials('Ada Lovelace'), 'AL');
      expect(getInitials('Ada King Lovelace'), 'AKL');
    });

    test('generateGroupCode has the NNN - NN - AA shape', () {
      final code = generateGroupCode();
      expect(RegExp(r'^\d{3} - \d{2} - [A-Z]{2}$').hasMatch(code), isTrue,
          reason: code);
    });
  });

  test('TaskModel.fromMap reads a stored task', () {
    final ts = Timestamp.fromDate(DateTime(2026, 12, 22));
    final task = TaskModel.fromMap('t1', {
      'title': 'Write rules',
      'description': 'Firestore',
      'color': 0xFF24A19C,
      'startDate': ts,
      'endDate': ts,
      'createdAt': ts,
      'updatedAt': ts,
      'todoList': [
        {'id': 'a', 'todoName': 'draft'}
      ],
    });
    expect(task.id, 't1');
    expect(task.todoList.single.todoName, 'draft');
    expect(task.getDateRangeString(), 'Dec 22');
  });
}
