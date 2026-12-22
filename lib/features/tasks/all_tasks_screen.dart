import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/tasks/task_widgets.dart';
import 'package:productiv_mobile/ui/common.dart';

enum _Filter { all, open, overdue, completed }

/// Every task assigned to you, across all your groups.
class AllTasksScreen extends ConsumerStatefulWidget {
  const AllTasksScreen({super.key});

  @override
  ConsumerState<AllTasksScreen> createState() => _AllTasksScreenState();
}

class _AllTasksScreenState extends ConsumerState<AllTasksScreen> {
  _Filter _filter = _Filter.open;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Scaffold(
      body: SafeArea(
        child: AsyncBody<List<Task>>(
          value: ref.watch(myTasksProvider),
          builder: (tasks) {
            final counts = {
              _Filter.all: tasks.length,
              _Filter.open: tasks.where((t) => !t.completed).length,
              _Filter.overdue: tasks.where((t) => t.isOverdue(now)).length,
              _Filter.completed: tasks.where((t) => t.completed).length,
            };
            final shown = sortTasks(tasks.where((t) {
              final f = switch (_filter) {
                _Filter.all => true,
                _Filter.open => !t.completed,
                _Filter.overdue => t.isOverdue(now),
                _Filter.completed => t.completed,
              };
              return f && (_query.isEmpty || t.title.toLowerCase().contains(_query));
            }));
            return ListView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              children: [
                ScreenHeader(
                  leading: const BackSquareButton(),
                  title: 'My tasks',
                  subtitle: '${counts[_Filter.open]} open across your groups',
                ),
                const SizedBox(height: 16),
                SearchField(hint: 'Search tasks', onChanged: (v) => setState(() => _query = v.trim().toLowerCase())),
                const SizedBox(height: 14),
                FilterChips<_Filter>(
                  options: [
                    (_Filter.open, 'Open · ${counts[_Filter.open]}'),
                    (_Filter.overdue, 'Overdue · ${counts[_Filter.overdue]}'),
                    (_Filter.completed, 'Done · ${counts[_Filter.completed]}'),
                    (_Filter.all, 'All · ${counts[_Filter.all]}'),
                  ],
                  selected: _filter,
                  onSelected: (f) => setState(() => _filter = f),
                ),
                const SizedBox(height: 16),
                if (shown.isEmpty)
                  EmptyState(
                    icon: _query.isEmpty ? LucideIcons.listChecks : LucideIcons.searchX,
                    title: _query.isEmpty ? 'Nothing here' : 'No matching tasks',
                    message: _query.isEmpty
                        ? 'Tasks assigned to you will appear here.'
                        : 'Try a different word or filter.',
                  )
                else
                  AppCard(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Column(children: [for (final t in shown) TaskRow(task: t, showGroup: true)]),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
