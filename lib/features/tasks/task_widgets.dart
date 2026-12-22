import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/tasks/task_details_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Groups the user belongs to, by id (for task colours and names).
final myGroupsByIdProvider = Provider<Map<String, Group>>((ref) {
  final groups = ref.watch(myGroupsProvider).valueOrNull ?? const [];
  return {for (final g in groups) g.id: g};
});

/// Rich card used on Home: group pill, title, priority, checklist, dates, people.
class TaskCard extends ConsumerWidget {
  const TaskCard({super.key, required this.task});
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(myGroupsByIdProvider)[task.groupId];
    final people = ref.watch(profilesProvider(profilesKey(task.assigneeIds))).valueOrNull ?? const {};
    final color = Color(group?.colorValue ?? Group.defaultColor);
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () => push(context, TaskDetailsScreen(groupId: task.groupId, taskId: task.id)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 5,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(group?.name ?? 'Group',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted(context))),
                        ),
                        const SizedBox(width: 8),
                        Tag(taskTag(context, task), small: true),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(task.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: ink(context),
                          decoration: task.completed ? TextDecoration.lineThrough : null,
                        )),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (task.checklist.isNotEmpty) ...[
                          Icon(LucideIcons.squareCheck, size: 15, color: muted(context)),
                          const SizedBox(width: 4),
                          Text('${task.checklistDone}/${task.checklist.length}',
                              style: TextStyle(fontSize: 12, color: muted(context))),
                          const SizedBox(width: 12),
                        ],
                        Icon(LucideIcons.calendar, size: 15, color: muted(context)),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(task.dueDate == null ? 'No due date' : shortDate(task.dueDate!),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12, color: muted(context))),
                        ),
                        AvatarStack(
                          people: [
                            for (final id in task.assigneeIds)
                              (name: people[id]?.displayName ?? '?', seed: id),
                          ],
                          size: 26,
                          max: 2,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact row used in group and "all tasks" lists. Tapping the circle
/// completes or reopens the task (any member may).
class TaskRow extends ConsumerWidget {
  const TaskRow({super.key, required this.task, this.showGroup = false});
  final Task task;
  final bool showGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(myGroupsByIdProvider)[task.groupId];
    final people = ref.watch(profilesProvider(profilesKey(task.assigneeIds))).valueOrNull ?? const {};
    final uid = ref.watch(currentUidProvider);

    final meta = <String>[
      if (showGroup && group != null) group.name,
      if (task.completed)
        'Finished${task.completedAt == null ? '' : ' ${shortDate(task.completedAt!)}'}'
      else if (task.dueDate != null)
        'Due ${shortDate(task.dueDate!)}',
      if (task.checklist.isNotEmpty && !task.completed) '${task.checklistDone}/${task.checklist.length} to-dos',
      if (task.assigneeIds.isNotEmpty)
        task.assigneeIds.length == 1
            ? (task.assigneeIds.first == uid ? 'You' : _shortName(people[task.assigneeIds.first]?.displayName))
            : '${task.assigneeIds.length} people',
    ];

    return AppCard(
      radius: 18,
      padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
      onTap: () => push(context, TaskDetailsScreen(groupId: task.groupId, taskId: task.id)),
      child: Row(
        children: [
          IconButton(
            tooltip: task.completed ? 'Reopen task' : 'Mark complete',
            onPressed: () async {
              try {
                await ref.read(taskRepositoryProvider).setCompleted(task, !task.completed);
              } catch (e) {
                if (context.mounted) showSnack(context, friendlyError(e));
              }
            },
            icon: task.completed
                ? Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: const Icon(LucideIcons.check, size: 14, color: Colors.white),
                  )
                : Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: isDark(context) ? AppColors.borderDark : const Color(0xFFC9D5D4), width: 2),
                    ),
                  ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: task.completed ? muted(context) : ink(context),
                        decoration: task.completed ? TextDecoration.lineThrough : null,
                      )),
                  if (meta.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(meta.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: muted(context))),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Tag(taskTag(context, task), small: true),
        ],
      ),
    );
  }

  static String _shortName(String? name) {
    if (name == null || name.trim().isEmpty) return '1 person';
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.length == 1 ? parts.first : '${parts.first} ${parts.last[0]}.';
  }
}

/// Sort: open tasks first (soonest due, undated last), then completed.
List<Task> sortTasks(Iterable<Task> tasks) {
  final list = tasks.toList();
  list.sort((a, b) {
    if (a.completed != b.completed) return a.completed ? 1 : -1;
    final ad = a.dueDate, bd = b.dueDate;
    if (ad == null && bd == null) return 0;
    if (ad == null) return 1;
    if (bd == null) return -1;
    return ad.compareTo(bd);
  });
  return list;
}
