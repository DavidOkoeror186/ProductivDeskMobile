import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/inbox/inbox_screen.dart';
import 'package:productiv_mobile/features/tasks/all_tasks_screen.dart';
import 'package:productiv_mobile/features/tasks/task_widgets.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
bool _sameDay(DateTime a, DateTime b) => _day(a) == _day(b);

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late DateTime _selected = _day(DateTime.now());
  String _query = '';

  String _greeting(DateTime now) => now.hour < 12
      ? 'Good morning'
      : now.hour < 17
          ? 'Good afternoon'
          : 'Good evening';

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final name = ref.watch(currentUserProfileProvider).valueOrNull?.displayName ?? '';
    final first = name.trim().split(RegExp(r'\s+')).first;
    final tasksAsync = ref.watch(myTasksProvider);

    return SafeArea(
      bottom: false,
      child: AsyncBody<List<Task>>(
        value: tasksAsync,
        builder: (tasks) {
          final open = tasks.where((t) => !t.completed).toList();
          final done = tasks.where((t) => t.completed).length;
          final overdue = open.where((t) => t.isOverdue(now)).length;
          final today = _day(now);

          // Checklist progress across today's tasks, or all open tasks if none are due today.
          final dueToday = tasks.where((t) => t.dueDate != null && _sameDay(t.dueDate!, today)).toList();
          final pool = dueToday.isEmpty ? open : dueToday;
          final items = pool.fold<int>(0, (s, t) => s + t.checklist.length);
          final ticked = pool.fold<int>(0, (s, t) => s + t.checklistDone);
          final pct = items == 0
              ? (pool.isEmpty ? 0.0 : pool.where((t) => t.completed).length / pool.length)
              : ticked / items;

          var shown = tasks.where((t) => t.dueDate != null && _sameDay(t.dueDate!, _selected));
          if (_selected == today) {
            // Today also shows anything overdue so it doesn't get lost.
            shown = tasks.where((t) =>
                (t.dueDate != null && _sameDay(t.dueDate!, today)) || t.isOverdue(now));
          }
          if (_query.isNotEmpty) {
            shown = tasks.where((t) => t.title.toLowerCase().contains(_query));
          }
          final list = sortTasks(shown);

          return ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(DateFormat('EEEE, MMMM d').format(now),
                            style: TextStyle(fontSize: 13, color: muted(context))),
                        const SizedBox(height: 2),
                        Text(first.isEmpty ? _greeting(now) : '${_greeting(now)}, $first',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: ink(context))),
                      ],
                    ),
                  ),
                  SquareIconButton(
                    icon: LucideIcons.bell,
                    tooltip: 'Notifications',
                    onPressed: () => push(context, const InboxScreen(standalone: true)),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SearchField(hint: 'Search your tasks', onChanged: (v) => setState(() => _query = v.trim().toLowerCase())),
              const SizedBox(height: 18),
              if (_query.isEmpty) ...[
                _FocusCard(
                  dueToday: dueToday.where((t) => !t.completed).length,
                  percent: pct,
                  active: open.length,
                  completed: done,
                  overdue: overdue,
                ),
                const SizedBox(height: 20),
                _WeekStrip(
                  selected: _selected,
                  today: today,
                  hasTasks: (d) => tasks.any((t) => !t.completed && t.dueDate != null && _sameDay(t.dueDate!, d)),
                  onSelected: (d) => setState(() => _selected = d),
                ),
                const SizedBox(height: 20),
              ],
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _query.isNotEmpty
                          ? 'Results'
                          : _selected == today
                              ? 'Tasks for today'
                              : 'Tasks for ${DateFormat('EEE d').format(_selected)}',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: ink(context)),
                    ),
                  ),
                  TextButton(
                    onPressed: () => push(context, const AllTasksScreen()),
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              if (list.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: EmptyState(
                    icon: _query.isNotEmpty ? LucideIcons.searchX : LucideIcons.coffee,
                    title: _query.isNotEmpty
                        ? 'No matching tasks'
                        : tasks.isEmpty
                            ? 'No tasks yet'
                            : 'Nothing due',
                    message: _query.isNotEmpty
                        ? 'Try a different word.'
                        : tasks.isEmpty
                            ? 'Tasks assigned to you in any group show up here.'
                            : 'Nothing assigned to you is due on this day.',
                  ),
                )
              else
                for (final t in list) ...[
                  TaskCard(task: t),
                  const SizedBox(height: 12),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _FocusCard extends StatelessWidget {
  const _FocusCard({
    required this.dueToday,
    required this.percent,
    required this.active,
    required this.completed,
    required this.overdue,
  });
  final int dueToday;
  final double percent;
  final int active;
  final int completed;
  final int overdue;

  @override
  Widget build(BuildContext context) {
    const white70 = Color(0xB3FFFFFF);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.tealDeep],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Today's focus", style: TextStyle(fontSize: 13, color: white70)),
                    const SizedBox(height: 4),
                    Text(
                      dueToday == 0 ? 'Nothing due today' : '$dueToday task${dueToday == 1 ? '' : 's'} due today',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ],
                ),
              ),
              SizedBox.square(
                dimension: 56,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: percent,
                      strokeWidth: 5,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Text('${(percent * 100).round()}%',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 14),
          Row(
            children: [
              _stat('$active', 'Active'),
              _stat('$completed', 'Completed'),
              _stat('$overdue', 'Overdue'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String v, String l) => Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(v, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
            Text(l, style: const TextStyle(fontSize: 12, color: Color(0xB3FFFFFF))),
          ],
        ),
      );
}

class _WeekStrip extends StatelessWidget {
  const _WeekStrip({required this.selected, required this.today, required this.hasTasks, required this.onSelected});
  final DateTime selected;
  final DateTime today;
  final bool Function(DateTime) hasTasks;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final monday = today.subtract(Duration(days: today.weekday - 1));
    return Row(
      children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: Builder(builder: (context) {
              final d = DateTime(monday.year, monday.month, monday.day + i);
              final sel = d == selected;
              final dot = hasTasks(d);
              return Padding(
                padding: EdgeInsets.only(left: i == 0 ? 0 : 3, right: i == 6 ? 0 : 3),
                child: Semantics(
                  button: true,
                  selected: sel,
                  label: DateFormat('EEEE d MMMM').format(d),
                  child: GestureDetector(
                    onTap: () => onSelected(d),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.button : cardColor(context),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: sel ? AppColors.button : borderColor(context)),
                      ),
                      child: Column(
                        children: [
                          Text(DateFormat('E').format(d).substring(0, 1),
                              style: TextStyle(fontSize: 12, color: sel ? Colors.white70 : muted(context))),
                          const SizedBox(height: 4),
                          Text('${d.day}',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: sel ? Colors.white : (d == today ? linkColor(context) : ink(context)))),
                          const SizedBox(height: 4),
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: dot ? (sel ? Colors.white : AppColors.primary) : Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
      ],
    );
  }
}
