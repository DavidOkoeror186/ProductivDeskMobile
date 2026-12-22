import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/tasks/task_form_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

class TaskDetailsScreen extends ConsumerWidget {
  const TaskDetailsScreen({super.key, required this.groupId, required this.taskId});
  final String groupId;
  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskProvider((groupId: groupId, taskId: taskId)));
    final group = ref.watch(groupProvider(groupId)).valueOrNull;
    final uid = ref.watch(currentUidProvider);
    final task = taskAsync.valueOrNull;
    final canEdit = task != null && uid != null && (task.createdBy == uid || (group?.isOwner(uid) ?? false));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: ScreenHeader(
                leading: const BackSquareButton(),
                title: 'Task details',
                centered: true,
                trailing: canEdit ? _OptionsButton(task: task, group: group) : const SizedBox(width: 44),
              ),
            ),
            Expanded(
              child: AsyncBody<Task?>(
                value: taskAsync,
                builder: (task) => task == null
                    ? const EmptyState(
                        icon: LucideIcons.fileX,
                        title: 'Task not found',
                        message: 'It may have been deleted.',
                      )
                    : _Body(task: task, group: group),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: task == null
          ? null
          : BottomActionBar(
              child: task.completed
                  ? OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                      icon: const Icon(LucideIcons.rotateCcw, size: 18),
                      label: const Text('Reopen task'),
                      onPressed: () => _setCompleted(context, ref, task, false),
                    )
                  : FilledButton.icon(
                      icon: const Icon(LucideIcons.check, size: 20),
                      label: const Text('Mark complete'),
                      onPressed: () => _setCompleted(context, ref, task, true),
                    ),
            ),
    );
  }

  Future<void> _setCompleted(BuildContext context, WidgetRef ref, Task task, bool value) async {
    try {
      await ref.read(taskRepositoryProvider).setCompleted(task, value);
      if (context.mounted) showSnack(context, value ? 'Task completed' : 'Task reopened');
    } catch (e) {
      if (context.mounted) showSnack(context, friendlyError(e));
    }
  }
}

class _OptionsButton extends ConsumerWidget {
  const _OptionsButton({required this.task, required this.group});
  final Task task;
  final Group? group;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PopupMenuButton<String>(
        tooltip: 'Task options',
        position: PopupMenuPosition.under,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: cardColor(context),
        onSelected: (v) async {
          if (v == 'edit') {
            push(context, TaskFormScreen(existing: task));
          } else if (v == 'delete') {
            final ok = await confirmDialog(
              context,
              icon: LucideIcons.trash2,
              title: 'Delete this task?',
              message: '"${task.title}" will be removed for everyone in the group. This can\'t be undone.',
              confirmLabel: 'Delete',
            );
            if (!ok || !context.mounted) return;
            try {
              await ref.read(taskRepositoryProvider).deleteTask(task);
              if (context.mounted) {
                Navigator.of(context).pop();
                showSnack(context, 'Task deleted');
              }
            } catch (e) {
              if (context.mounted) showSnack(context, friendlyError(e));
            }
          }
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'edit',
            child: Row(children: [
              Icon(LucideIcons.pencil, size: 18, color: ink(context)),
              const SizedBox(width: 10),
              const Text('Edit task'),
            ]),
          ),
          const PopupMenuItem(
            value: 'delete',
            child: Row(children: [
              Icon(LucideIcons.trash2, size: 18, color: Color(0xFFC81E1E)),
              SizedBox(width: 10),
              Text('Delete task', style: TextStyle(color: Color(0xFFC81E1E))),
            ]),
          ),
        ],
        child: IgnorePointer(
          child: SquareIconButton(icon: LucideIcons.ellipsis, tooltip: 'Task options', onPressed: () {}),
        ),
      );
}

class _Body extends ConsumerWidget {
  const _Body({required this.task, required this.group});
  final Task task;
  final Group? group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final people =
        ref.watch(profilesProvider(profilesKey([...task.assigneeIds, task.createdBy]))).valueOrNull ?? const {};
    final uid = ref.watch(currentUidProvider);
    final due = task.dueDate;
    final overdue = task.isOverdue();
    final done = task.checklistDone;
    final total = task.checklist.length;

    String nameOf(String id) => id == uid ? 'You' : (people[id]?.displayName ?? '…');

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (group != null) Tag(brandTag(context, group!.name)),
            Tag(TagStyle('${task.priority.label} priority', priorityTag(context, task.priority).fg,
                priorityTag(context, task.priority).bg)),
            if (task.completed) Tag(taskTag(context, task)),
          ],
        ),
        const SizedBox(height: 10),
        Text(task.title,
            style: TextStyle(
                fontSize: 24, height: 1.25, fontWeight: FontWeight.w600, letterSpacing: -0.4, color: ink(context))),
        const SizedBox(height: 16),
        AppCard(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      icon: LucideIcons.calendarClock,
                      iconColor: overdue ? const Color(0xFFC81E1E) : const Color(0xFFC2410C),
                      iconBg: overdue ? const Color(0xFFFDECEC) : const Color(0xFFFFF0E5),
                      label: task.completed ? 'Due' : dueLabel(due),
                      value: due == null ? 'None' : shortDate(due),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _InfoCell(
                      icon: LucideIcons.user,
                      label: 'Created by',
                      value: nameOf(task.createdBy),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Divider(height: 1, color: borderColor(context)),
              ),
              Row(
                children: [
                  Text('Assigned to', style: TextStyle(fontSize: 13, color: muted(context))),
                  const Spacer(),
                  if (task.assigneeIds.isEmpty)
                    Text('No one yet', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context)))
                  else
                    AvatarStack(
                      people: [for (final id in task.assigneeIds) people[id] ?? AppUser(uid: id, displayName: '?')],
                      size: 30,
                    ),
                ],
              ),
              if (task.assigneeIds.isNotEmpty) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(task.assigneeIds.map(nameOf).join(', '),
                      textAlign: TextAlign.right, style: TextStyle(fontSize: 12, color: muted(context))),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Description', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink(context))),
        const SizedBox(height: 6),
        Text(task.description.trim().isEmpty ? 'No description.' : task.description,
            style: TextStyle(fontSize: 14, height: 1.6, color: muted(context))),
        const SizedBox(height: 20),
        if (total > 0)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('To-do list',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink(context))),
                    const Spacer(),
                    Text('$done of $total · ${(done * 100 / total).round()}%',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: linkColor(context))),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: done / total,
                    minHeight: 6,
                    backgroundColor: chipFill(context),
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                for (final item in task.checklist)
                  _ChecklistTile(
                    item: item,
                    onChanged: (v) async {
                      final updated = [
                        for (final c in task.checklist) c.id == item.id ? c.copyWith(done: v) : c,
                      ];
                      try {
                        await ref.read(taskRepositoryProvider).setChecklist(task, updated);
                      } catch (e) {
                        if (context.mounted) showSnack(context, friendlyError(e));
                      }
                    },
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _InfoCell extends StatelessWidget {
  const _InfoCell({required this.icon, required this.label, required this.value, this.iconColor, this.iconBg});
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;
  final Color? iconBg;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark(context) ? chipFill(context) : (iconBg ?? chipFill(context)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor ?? muted(context)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11, color: muted(context))),
                Text(value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ink(context))),
              ],
            ),
          ),
        ],
      );
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({required this.item, required this.onChanged});
  final ChecklistItem item;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () => onChanged(!item.done),
        borderRadius: BorderRadius.circular(10),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: item.done ? AppColors.primary : cardColor(context),
                  borderRadius: BorderRadius.circular(7),
                  border: item.done
                      ? null
                      : Border.all(color: isDark(context) ? AppColors.borderDark : const Color(0xFFC9D5D4), width: 2),
                ),
                child: item.done ? const Icon(LucideIcons.check, size: 14, color: Colors.white) : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(item.title,
                    semanticsLabel: '${item.title}, ${item.done ? 'done' : 'not done'}',
                    style: TextStyle(
                      fontSize: 14,
                      color: item.done ? muted(context) : ink(context),
                      decoration: item.done ? TextDecoration.lineThrough : null,
                    )),
              ),
            ],
          ),
        ),
      );
}
