import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';
import 'package:uuid/uuid.dart';

/// New task (no [existing]) or edit task. Start dates were cut; a task has
/// a due date only. Tasks take their group's colour.
class TaskFormScreen extends ConsumerStatefulWidget {
  const TaskFormScreen({super.key, this.existing, this.groupId});
  final Task? existing;
  final String? groupId;

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title ?? '');
  late final _description = TextEditingController(text: widget.existing?.description ?? '');
  final _newTodo = TextEditingController();
  late String? _groupId = widget.existing?.groupId ?? widget.groupId;
  late DateTime? _due = widget.existing?.dueDate;
  late TaskPriority _priority = widget.existing?.priority ?? TaskPriority.medium;
  late List<ChecklistItem> _checklist = [...?widget.existing?.checklist];
  late Set<String> _assignees = {...?widget.existing?.assigneeIds};
  bool _saving = false;

  bool get _editing => widget.existing != null;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _newTodo.dispose();
    super.dispose();
  }

  void _addTodo() {
    final text = _newTodo.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _checklist = [..._checklist, ChecklistItem(id: const Uuid().v4(), title: text)];
      _newTodo.clear();
    });
  }

  Future<void> _pickDue() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
      helpText: 'Due date',
    );
    if (picked != null) {
      // End of the chosen day, so "due today" isn't overdue at noon.
      setState(() => _due = DateTime(picked.year, picked.month, picked.day, 23, 59));
    }
  }

  Future<void> _pickAssignees(Group group) async {
    final result = await showModalBottomSheet<Set<String>>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: cardColor(context),
      builder: (_) => AssignPeopleSheet(groupId: group.id, initial: _assignees),
    );
    if (result != null) setState(() => _assignees = result);
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (_groupId == null) {
      showSnack(context, 'Choose a group for this task');
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    final uid = ref.read(currentUidProvider)!;
    setState(() => _saving = true);
    try {
      final repo = ref.read(taskRepositoryProvider);
      if (_editing) {
        await repo.updateTask(widget.existing!.copyWith(
          title: _title.text.trim(),
          description: _description.text.trim(),
          priority: _priority,
          dueDate: _due,
          clearDueDate: _due == null,
          assigneeIds: _assignees.toList(),
          checklist: _checklist,
        ));
      } else {
        await repo.createTask(Task(
          id: '',
          groupId: _groupId!,
          title: _title.text.trim(),
          description: _description.text.trim(),
          priority: _priority,
          dueDate: _due,
          assigneeIds: _assignees.toList(),
          createdBy: uid,
          checklist: _checklist,
        ));
      }
      if (mounted) {
        Navigator.of(context).pop();
        showSnack(context, _editing ? 'Task updated' : 'Task created');
      }
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(myGroupsProvider).valueOrNull ?? const <Group>[];
    final group = groups.where((g) => g.id == _groupId).firstOrNull;
    final members = _groupId == null
        ? const <AppUser>[]
        : ref.watch(groupMembersProvider(_groupId!)).valueOrNull ?? const <AppUser>[];
    final uid = ref.watch(currentUidProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: ScreenHeader(
                leading: const BackSquareButton(icon: LucideIcons.x, tooltip: 'Close'),
                title: _editing ? 'Edit task' : 'New task',
                centered: true,
                trailing: const SizedBox(width: 44),
              ),
            ),
            Expanded(
              child: groups.isEmpty && !_editing
                  ? const EmptyState(
                      icon: LucideIcons.users,
                      title: 'Join a group first',
                      message: 'Tasks live in groups. Create a group or join one with its code from the Groups tab.',
                    )
                  : Form(
                      key: _formKey,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                        children: [
                          _GroupPicker(
                            groups: groups,
                            selected: group,
                            enabled: !_editing,
                            onChanged: (g) => setState(() {
                              _groupId = g.id;
                              _assignees = {};
                            }),
                          ),
                          const SizedBox(height: 16),
                          AppCard(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text('Title',
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted(context))),
                                TextFormField(
                                  controller: _title,
                                  textCapitalization: TextCapitalization.sentences,
                                  maxLength: 80,
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: ink(context)),
                                  decoration: bareInput('What needs doing?'),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Give the task a title' : null,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: Divider(height: 1, color: borderColor(context)),
                                ),
                                Text('Description',
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted(context))),
                                TextFormField(
                                  controller: _description,
                                  textCapitalization: TextCapitalization.sentences,
                                  minLines: 2,
                                  maxLines: 5,
                                  maxLength: 200,
                                  style: TextStyle(fontSize: 14, height: 1.5, color: ink(context)),
                                  decoration: bareInput('Add details (optional)'),
                                  buildCounter: (context, {required currentLength, required isFocused, maxLength}) =>
                                      Text('$currentLength/$maxLength',
                                          style: TextStyle(fontSize: 11, color: muted(context))),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          _DueButton(
                            due: _due,
                            onTap: _pickDue,
                            onClear: _due == null ? null : () => setState(() => _due = null),
                          ),
                          const SizedBox(height: 20),
                          _label(context, 'Priority'),
                          _PriorityPicker(value: _priority, onChanged: (p) => setState(() => _priority = p)),
                          const SizedBox(height: 20),
                          _label(context, 'To-do list'),
                          AppCard(
                            radius: 16,
                            padding: const EdgeInsets.fromLTRB(14, 4, 6, 4),
                            child: Column(
                              children: [
                                ReorderableListView(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  buildDefaultDragHandles: false,
                                  onReorderItem: (a, b) => setState(() {
                                    final list = [..._checklist];
                                    list.insert(b, list.removeAt(a));
                                    _checklist = list;
                                  }),
                                  children: [
                                    for (final (i, item) in _checklist.indexed)
                                      Container(
                                        key: ValueKey(item.id),
                                        height: 44,
                                        decoration: BoxDecoration(
                                            border: Border(bottom: BorderSide(color: borderColor(context)))),
                                        child: Row(
                                          children: [
                                            ReorderableDragStartListener(
                                              index: i,
                                              child: Icon(LucideIcons.gripVertical, size: 16, color: muted(context)),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(item.title,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(fontSize: 14, color: ink(context))),
                                            ),
                                            IconButton(
                                              tooltip: 'Remove to-do',
                                              icon: Icon(LucideIcons.x, size: 16, color: muted(context)),
                                              onPressed: () =>
                                                  setState(() => _checklist = [..._checklist]..removeAt(i)),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(LucideIcons.plus, size: 18, color: linkColor(context)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: TextField(
                                        controller: _newTodo,
                                        maxLength: 60,
                                        textCapitalization: TextCapitalization.sentences,
                                        onSubmitted: (_) => _addTodo(),
                                        style: TextStyle(fontSize: 14, color: ink(context)),
                                        decoration: bareInput('Add a to-do',
                                            hintStyle:
                                                TextStyle(color: linkColor(context), fontWeight: FontWeight.w500)),
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Add to-do',
                                      onPressed: _addTodo,
                                      icon: Icon(LucideIcons.cornerDownLeft, size: 16, color: muted(context)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          _label(context, 'Assigned to'),
                          AppCard(
                            radius: 16,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                            onTap: group == null ? null : () => _pickAssignees(group),
                            child: SizedBox(
                              height: 52,
                              child: Row(
                                children: [
                                  Icon(LucideIcons.userPlus, size: 20, color: linkColor(context)),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _assignees.isEmpty
                                          ? 'Assign people'
                                          : _assignees
                                              .map((id) => id == uid
                                                  ? 'You'
                                                  : members.where((m) => m.uid == id).firstOrNull?.displayName ?? '…')
                                              .join(', '),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: ink(context)),
                                    ),
                                  ),
                                  if (_assignees.isNotEmpty)
                                    AvatarStack(
                                      people: [
                                        for (final id in _assignees)
                                          (
                                            name: members.where((m) => m.uid == id).firstOrNull?.displayName ?? '?',
                                            seed: id
                                          )
                                      ],
                                      size: 26,
                                    ),
                                  const SizedBox(width: 4),
                                  Icon(LucideIcons.chevronRight, size: 18, color: muted(context)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: groups.isEmpty && !_editing
          ? null
          : BottomActionBar(
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : Text(_editing ? 'Save changes' : 'Create task'),
              ),
            ),
    );
  }

  Widget _label(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ink(context))),
      );
}

class _GroupPicker extends StatelessWidget {
  const _GroupPicker({required this.groups, required this.selected, required this.onChanged, required this.enabled});
  final List<Group> groups;
  final Group? selected;
  final ValueChanged<Group> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) => AppCard(
        radius: 16,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        onTap: !enabled
            ? null
            : () async {
                final g = await showModalBottomSheet<Group>(
                  context: context,
                  showDragHandle: true,
                  backgroundColor: cardColor(context),
                  builder: (context) => SafeArea(
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                          child: Text('Choose a group',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: ink(context))),
                        ),
                        for (final g in groups)
                          ListTile(
                            leading: GroupBadge(name: g.name, color: Color(g.colorValue), size: 36),
                            title: Text(g.name),
                            trailing:
                                g.id == selected?.id ? const Icon(LucideIcons.check, color: AppColors.primary) : null,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            onTap: () => Navigator.of(context).pop(g),
                          ),
                      ],
                    ),
                  ),
                );
                if (g != null) onChanged(g);
              },
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              if (selected != null)
                GroupBadge(name: selected!.name, color: Color(selected!.colorValue), size: 32)
              else
                Icon(LucideIcons.users, size: 20, color: muted(context)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Group', style: TextStyle(fontSize: 11, color: muted(context))),
                    Text(selected?.name ?? 'Choose a group',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink(context))),
                  ],
                ),
              ),
              if (enabled) Icon(LucideIcons.chevronDown, size: 18, color: muted(context)),
            ],
          ),
        ),
      );
}

class _DueButton extends StatelessWidget {
  const _DueButton({required this.due, required this.onTap, this.onClear});
  final DateTime? due;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) => Material(
        color: cardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor(context), width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: SizedBox(
            height: 60,
            child: Row(
              children: [
                const SizedBox(width: 14),
                Icon(LucideIcons.calendarClock, size: 20, color: muted(context)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Due', style: TextStyle(fontSize: 11, color: muted(context))),
                      Text(due == null ? 'No due date' : longDate(due!),
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ink(context))),
                    ],
                  ),
                ),
                if (onClear != null)
                  IconButton(
                    tooltip: 'Clear due date',
                    icon: Icon(LucideIcons.x, size: 16, color: muted(context)),
                    onPressed: onClear,
                  ),
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
      );
}

class _PriorityPicker extends StatelessWidget {
  const _PriorityPicker({required this.value, required this.onChanged});
  final TaskPriority value;
  final ValueChanged<TaskPriority> onChanged;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          for (final (i, p)
              in [TaskPriority.critical, TaskPriority.high, TaskPriority.medium, TaskPriority.low].indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Semantics(
                selected: p == value,
                button: true,
                label: '${p.label} priority',
                child: Material(
                  color: p == value ? priorityTag(context, p).bg : cardColor(context),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: p == value ? priorityColor(p) : borderColor(context), width: 1.5),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onChanged(p),
                    child: SizedBox(
                      height: 44,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(color: priorityColor(p), shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(p.label,
                                maxLines: 1,
                                overflow: TextOverflow.fade,
                                softWrap: false,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: p == value ? FontWeight.w600 : FontWeight.w500,
                                  color: p == value ? priorityTag(context, p).fg : ink(context),
                                )),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      );
}

/// Bottom sheet: pick assignees from the group's members.
class AssignPeopleSheet extends ConsumerStatefulWidget {
  const AssignPeopleSheet({super.key, required this.groupId, required this.initial});
  final String groupId;
  final Set<String> initial;

  @override
  ConsumerState<AssignPeopleSheet> createState() => _AssignPeopleSheetState();
}

class _AssignPeopleSheetState extends ConsumerState<AssignPeopleSheet> {
  late final Set<String> _selected = {...widget.initial};
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final members = ref.watch(groupMembersProvider(widget.groupId));
    final uid = ref.watch(currentUidProvider);
    final group = ref.watch(groupProvider(widget.groupId)).valueOrNull;
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 0, 24, 16 + MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text('Assign people',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: ink(context))),
                  const Spacer(),
                  Text('${_selected.length} selected', style: TextStyle(fontSize: 13, color: muted(context))),
                ],
              ),
              const SizedBox(height: 14),
              SearchField(hint: 'Search members', onChanged: (v) => setState(() => _query = v.toLowerCase())),
              const SizedBox(height: 8),
              Expanded(
                child: AsyncBody<List<AppUser>>(
                  value: members,
                  builder: (list) {
                    final shown = list.where((m) => m.displayName.toLowerCase().contains(_query)).toList();
                    return ListView(
                      children: [
                        for (final m in shown)
                          CheckboxListTile(
                            value: _selected.contains(m.uid),
                            onChanged: (v) =>
                                setState(() => v == true ? _selected.add(m.uid) : _selected.remove(m.uid)),
                            contentPadding: EdgeInsets.zero,
                            activeColor: AppColors.primary,
                            checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            secondary: Avatar(name: m.displayName, seed: m.uid),
                            title: Text(m.uid == uid ? '${m.displayName} (you)' : m.displayName,
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: ink(context))),
                            subtitle: Text(group?.isOwner(m.uid) == true ? 'Owner' : 'Member',
                                style: TextStyle(fontSize: 12, color: muted(context))),
                          ),
                      ],
                    );
                  },
                ),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(_selected),
                child: Text(_selected.isEmpty
                    ? 'Assign no one'
                    : 'Assign ${_selected.length} ${_selected.length == 1 ? 'person' : 'people'}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
