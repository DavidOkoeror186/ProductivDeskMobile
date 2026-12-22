import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/groups/group_settings_screen.dart';
import 'package:productiv_mobile/features/groups/members_screen.dart';
import 'package:productiv_mobile/features/tasks/task_form_screen.dart';
import 'package:productiv_mobile/features/tasks/task_widgets.dart';
import 'package:productiv_mobile/ui/common.dart';

enum _Tab { tasks, members }

enum _TaskFilter { open, mine, done }

class GroupSpaceScreen extends ConsumerStatefulWidget {
  const GroupSpaceScreen({super.key, required this.groupId});
  final String groupId;

  @override
  ConsumerState<GroupSpaceScreen> createState() => _GroupSpaceScreenState();
}

class _GroupSpaceScreenState extends ConsumerState<GroupSpaceScreen> {
  _Tab _tab = _Tab.tasks;
  _TaskFilter _filter = _TaskFilter.open;

  @override
  Widget build(BuildContext context) {
    final groupAsync = ref.watch(groupProvider(widget.groupId));
    final uid = ref.watch(currentUidProvider) ?? '';
    final group = groupAsync.valueOrNull;
    final isMember = group?.isMember(uid) ?? false;

    return Scaffold(
      floatingActionButton: _tab == _Tab.tasks && isMember
          ? FloatingActionButton.extended(
              backgroundColor: const Color(0xFF19807B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              icon: const Icon(LucideIcons.plus),
              label: const Text('New task', style: TextStyle(fontWeight: FontWeight.w600)),
              onPressed: () => push(context, TaskFormScreen(groupId: widget.groupId)),
            )
          : null,
      body: SafeArea(
        bottom: false,
        child: AsyncBody<Group?>(
          value: groupAsync,
          builder: (group) {
            if (group == null || !group.isMember(uid)) {
              return Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(24, 8, 24, 0),
                    child: Align(alignment: Alignment.centerLeft, child: BackSquareButton()),
                  ),
                  const Spacer(),
                  EmptyState(
                    icon: LucideIcons.userX,
                    title: group == null ? 'Group not found' : 'You\'re not in this group',
                    message: group == null
                        ? 'It may have been deleted by its owner.'
                        : 'You left this group or were removed. Ask the owner for the code to join again.',
                  ),
                  const Spacer(flex: 2),
                ],
              );
            }
            return _Content(
              group: group,
              uid: uid,
              tab: _tab,
              filter: _filter,
              onTab: (t) => setState(() => _tab = t),
              onFilter: (f) => setState(() => _filter = f),
            );
          },
        ),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({
    required this.group,
    required this.uid,
    required this.tab,
    required this.filter,
    required this.onTab,
    required this.onFilter,
  });
  final Group group;
  final String uid;
  final _Tab tab;
  final _TaskFilter filter;
  final ValueChanged<_Tab> onTab;
  final ValueChanged<_TaskFilter> onFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(groupTasksProvider(group.id));
    final tasks = tasksAsync.valueOrNull ?? const <Task>[];
    final members = ref.watch(groupMembersProvider(group.id)).valueOrNull ?? const [];
    final owner = group.isOwner(uid);

    final open = tasks.where((t) => !t.completed).length;
    final mine = tasks.where((t) => t.isAssignedTo(uid) && !t.completed).length;
    final done = tasks.length - open;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
      children: [
        Row(
          children: [
            const BackSquareButton(),
            const Spacer(),
            SquareIconButton(
              icon: LucideIcons.settings,
              tooltip: 'Group settings',
              onPressed: () => push(context, GroupSettingsScreen(groupId: group.id)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            GroupBadge(name: group.name, color: Color(group.colorValue), size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(group.name,
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.4, color: ink(context))),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(owner ? LucideIcons.crown : LucideIcons.user, size: 14, color: muted(context)),
                      const SizedBox(width: 6),
                      Text(owner ? 'You own this group' : 'You\'re a member',
                          style: TextStyle(fontSize: 13, color: muted(context))),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (group.description.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(group.description, style: TextStyle(fontSize: 14, height: 1.55, color: muted(context))),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => onTab(_Tab.members),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    AvatarStack(
                      people: [for (final m in members) (name: m.displayName, seed: m.uid)],
                      ring: Theme.of(context).scaffoldBackgroundColor,
                    ),
                    const SizedBox(width: 8),
                    Text('${group.memberIds.length} member${group.memberIds.length == 1 ? '' : 's'}',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
                  ],
                ),
              ),
            ),
            const Spacer(),
            CodeChip(code: group.code),
          ],
        ),
        const SizedBox(height: 16),
        Segmented<_Tab>(
          options: [(_Tab.tasks, 'Tasks · ${tasks.length}'), (_Tab.members, 'Members · ${group.memberIds.length}')],
          selected: tab,
          onSelected: onTab,
        ),
        const SizedBox(height: 16),
        if (tab == _Tab.tasks) ...[
          FilterChips<_TaskFilter>(
            options: [
              (_TaskFilter.open, 'Open · $open'),
              (_TaskFilter.mine, 'Mine · $mine'),
              (_TaskFilter.done, 'Done · $done'),
            ],
            selected: filter,
            onSelected: onFilter,
          ),
          const SizedBox(height: 12),
          AsyncBody<List<Task>>(
            value: tasksAsync,
            builder: (all) {
              final shown = sortTasks(all.where((t) => switch (filter) {
                    _TaskFilter.open => !t.completed,
                    _TaskFilter.mine => t.isAssignedTo(uid) && !t.completed,
                    _TaskFilter.done => t.completed,
                  }));
              if (shown.isEmpty) {
                return EmptyState(
                  icon: filter == _TaskFilter.done ? LucideIcons.circleCheck : LucideIcons.clipboardList,
                  title: switch (filter) {
                    _TaskFilter.open => all.isEmpty ? 'No tasks yet' : 'All caught up',
                    _TaskFilter.mine => 'Nothing assigned to you',
                    _TaskFilter.done => 'Nothing finished yet',
                  },
                  message: all.isEmpty
                      ? 'Add the first task for this group with the New task button.'
                      : 'Tasks will show up here as the group works.',
                );
              }
              return Column(
                children: [for (final t in shown) ...[TaskRow(task: t), const SizedBox(height: 10)]],
              );
            },
          ),
        ] else
          MembersList(group: group),
      ],
    );
  }
}

/// "K7P-4QX" chip; tap copies the code.
class CodeChip extends StatelessWidget {
  const CodeChip({super.key, required this.code});
  final String code;

  @override
  Widget build(BuildContext context) => Material(
        color: cardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: borderColor(context), width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: GroupRepository.formatCode(code)));
            if (context.mounted) showSnack(context, 'Group code copied');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Code: ${GroupRepository.formatCode(code)}',
                    semanticsLabel: 'Copy group code ${GroupRepository.formatCode(code)}',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: muted(context))),
                const SizedBox(width: 6),
                Icon(LucideIcons.copy, size: 14, color: muted(context)),
              ],
            ),
          ),
        ),
      );
}
