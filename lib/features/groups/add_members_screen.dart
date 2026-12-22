import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Owner adds people they already share another group with. Everyone else
/// joins with the group code (emails aren't stored, so there's no lookup).
class AddMembersScreen extends ConsumerStatefulWidget {
  const AddMembersScreen({super.key, required this.groupId});
  final String groupId;

  @override
  ConsumerState<AddMembersScreen> createState() => _AddMembersScreenState();
}

class _AddMembersScreenState extends ConsumerState<AddMembersScreen> {
  final _selected = <String>{};
  String _query = '';
  bool _saving = false;

  Future<void> _add(Group group, Map<String, AppUser> people) async {
    setState(() => _saving = true);
    try {
      await ref.read(groupRepositoryProvider).addMembers(group.id, _selected);
      if (!mounted) return;
      final n = _selected.length;
      showSnack(context, n == 1 ? '${people[_selected.first]?.displayName ?? 'Member'} added' : '$n members added');
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final group = ref.watch(groupProvider(widget.groupId)).valueOrNull;
    final myGroups = ref.watch(myGroupsProvider).valueOrNull ?? const <Group>[];
    final uid = ref.watch(currentUidProvider) ?? '';

    // Everyone from your other groups who isn't in this one yet, with the
    // groups you share so the list says where you know them from.
    final sharedIn = <String, List<String>>{};
    for (final g in myGroups) {
      if (g.id == widget.groupId) continue;
      for (final m in g.memberIds) {
        if (m == uid || (group?.memberIds.contains(m) ?? true)) continue;
        sharedIn.putIfAbsent(m, () => []).add(g.name);
      }
    }
    final people = ref.watch(profilesProvider(profilesKey(sharedIn.keys))).valueOrNull ?? const <String, AppUser>{};
    final rows = sharedIn.keys
        .map((id) => people[id] ?? AppUser(uid: id, displayName: '…'))
        .where((p) => p.displayName.toLowerCase().contains(_query))
        .toList()
      ..sort((a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: [
            ScreenHeader(leading: const BackSquareButton(), title: 'Add members', subtitle: group?.name),
            const SizedBox(height: 16),
            SearchField(hint: 'Search by name', onChanged: (v) => setState(() => _query = v.trim().toLowerCase())),
            if (_selected.isNotEmpty) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final id in _selected)
                    _Chip(
                      name: people[id]?.displayName ?? '…',
                      seed: id,
                      onRemove: () => setState(() => _selected.remove(id)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            if (sharedIn.isEmpty)
              EmptyState(
                icon: LucideIcons.usersRound,
                title: 'No one to add yet',
                message: 'People from your other groups show up here. '
                    'For anyone else, share the group code${group == null ? '' : ' from group settings'}.',
              )
            else ...[
              const SectionLabel("People you've worked with"),
              AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    for (final (i, p) in rows.indexed)
                      _PersonRow(
                        person: p,
                        subtitle: 'In ${sharedIn[p.uid]!.join(', ')}',
                        selected: _selected.contains(p.uid),
                        showDivider: i < rows.length - 1,
                        onTap: () => setState(() {
                          if (!_selected.remove(p.uid)) _selected.add(p.uid);
                        }),
                      ),
                    if (rows.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Text('No one matches "$_query"', style: TextStyle(color: muted(context))),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: sharedIn.isEmpty
          ? null
          : BottomActionBar(
              child: FilledButton(
                onPressed: _selected.isEmpty || _saving || group == null ? null : () => _add(group, people),
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : Text(_selected.isEmpty
                        ? 'Select people to add'
                        : 'Add ${_selected.length} member${_selected.length == 1 ? '' : 's'}'),
              ),
            ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.name, required this.seed, required this.onRemove});
  final String name;
  final String seed;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Container(
        height: 36,
        padding: const EdgeInsets.only(left: 4),
        decoration: BoxDecoration(
          color: isDark(context) ? AppColors.primary.withValues(alpha: 0.14) : AppColors.tintLight,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Avatar(name: name, seed: seed, size: 28),
            const SizedBox(width: 8),
            Text(name.split(' ').first,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
            IconButton(
              tooltip: 'Remove $name',
              visualDensity: VisualDensity.compact,
              iconSize: 14,
              color: linkColor(context),
              icon: const Icon(LucideIcons.x),
              onPressed: onRemove,
            ),
          ],
        ),
      );
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.person,
    required this.subtitle,
    required this.selected,
    required this.showDivider,
    required this.onTap,
  });
  final AppUser person;
  final String subtitle;
  final bool selected;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        checked: selected,
        button: true,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 62),
            decoration: BoxDecoration(
              border: showDivider ? Border(bottom: BorderSide(color: borderColor(context))) : null,
            ),
            child: Row(
              children: [
                Avatar(name: person.displayName, seed: person.uid),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(person.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: ink(context))),
                      Text(subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: muted(context))),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: selected ? null : Border.all(color: const Color(0xFFC9D5D4), width: 2),
                  ),
                  child: selected ? const Icon(LucideIcons.check, size: 14, color: Colors.white) : null,
                ),
              ],
            ),
          ),
        ),
      );
}
