import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/groups/create_group_screen.dart';
import 'package:productiv_mobile/features/groups/group_space_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

enum _Filter { all, owner, member }

class GroupsScreen extends ConsumerStatefulWidget {
  const GroupsScreen({super.key});

  @override
  ConsumerState<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends ConsumerState<GroupsScreen> {
  _Filter _filter = _Filter.all;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final groupsAsync = ref.watch(myGroupsProvider);
    final uid = ref.watch(currentUidProvider) ?? '';
    final groups = groupsAsync.valueOrNull ?? const <Group>[];
    final owned = groups.where((g) => g.isOwner(uid)).length;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
        children: [
          ScreenHeader(
            title: 'Groups',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    textStyle: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  icon: const Icon(LucideIcons.hash, size: 18),
                  label: const Text('Join with code'),
                  onPressed: () => showJoinGroupSheet(context),
                ),
                const SizedBox(width: 8),
                SquareIconButton(
                  icon: LucideIcons.plus,
                  tooltip: 'Create group',
                  filled: true,
                  onPressed: () => push(context, const CreateGroupScreen()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SearchField(hint: 'Search groups', onChanged: (v) => setState(() => _query = v.toLowerCase())),
          const SizedBox(height: 16),
          FilterChips<_Filter>(
            options: [
              (_Filter.all, 'All · ${groups.length}'),
              (_Filter.owner, 'Owner · $owned'),
              (_Filter.member, 'Member · ${groups.length - owned}'),
            ],
            selected: _filter,
            onSelected: (f) => setState(() => _filter = f),
          ),
          const SizedBox(height: 16),
          AsyncBody<List<Group>>(
            value: groupsAsync,
            builder: (all) {
              if (all.isEmpty) {
                return EmptyState(
                  icon: LucideIcons.users,
                  title: 'No groups yet',
                  message: 'Create a group for your team, or join one with the code someone shared with you.',
                  action: FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size(220, 52)),
                    icon: const Icon(LucideIcons.plus, size: 20),
                    label: const Text('Create a group'),
                    onPressed: () => push(context, const CreateGroupScreen()),
                  ),
                );
              }
              final shown = all.where((g) {
                if (_filter == _Filter.owner && !g.isOwner(uid)) return false;
                if (_filter == _Filter.member && g.isOwner(uid)) return false;
                return g.name.toLowerCase().contains(_query);
              }).toList();
              if (shown.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Text('No groups match.', textAlign: TextAlign.center, style: TextStyle(color: muted(context))),
                );
              }
              return Column(
                children: [
                  for (final g in shown) ...[GroupCard(group: g), const SizedBox(height: 12)],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class GroupCard extends ConsumerWidget {
  const GroupCard({super.key, required this.group});
  final Group group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = ref.watch(currentUidProvider) ?? '';
    final tasks = ref.watch(groupTasksProvider(group.id)).valueOrNull ?? const [];
    final done = tasks.where((t) => t.completed).length;
    final overdue = tasks.where((t) => t.isOverdue()).length;
    final active = tasks.length - done;
    final owner = group.isOwner(uid);

    return AppCard(
      onTap: () => push(context, GroupSpaceScreen(groupId: group.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GroupBadge(name: group.name, color: Color(group.colorValue)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(group.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink(context))),
                        ),
                        const SizedBox(width: 6),
                        Tag(brandTag(context, owner ? 'Owner' : 'Member'), small: true),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${group.memberIds.length} member${group.memberIds.length == 1 ? '' : 's'} · '
                      'updated ${timeAgo(group.updatedAt)}',
                      style: TextStyle(fontSize: 12, color: muted(context)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: StatTile(value: '$active', label: 'Active')),
              const SizedBox(width: 8),
              Expanded(child: StatTile(value: '$done', label: 'Completed', color: _green(context))),
              const SizedBox(width: 8),
              Expanded(child: StatTile(value: '$overdue', label: 'Overdue', color: _red(context))),
            ],
          ),
        ],
      ),
    );
  }
}

Color _green(BuildContext context) => isDark(context) ? const Color(0xFF6EE7B7) : const Color(0xFF047857);
Color _red(BuildContext context) => isDark(context) ? const Color(0xFFFCA5A5) : const Color(0xFFC81E1E);

// ---------------------------------------------------------------- join sheet

Future<void> showJoinGroupSheet(BuildContext context) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: cardColor(context),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => const _JoinGroupSheet(),
    );

class _JoinGroupSheet extends ConsumerStatefulWidget {
  const _JoinGroupSheet();

  @override
  ConsumerState<_JoinGroupSheet> createState() => _JoinGroupSheetState();
}

class _JoinGroupSheetState extends ConsumerState<_JoinGroupSheet> {
  final _code = TextEditingController();
  Group? _preview;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _lookUp() async {
    FocusScope.of(context).unfocus();
    final code = GroupRepository.normalizeCode(_code.text);
    if (code.length != 6) {
      setState(() => _error = 'Group codes have 6 characters, like K7P-4QX.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _preview = null;
    });
    try {
      final g = await ref.read(groupRepositoryProvider).previewCode(code);
      setState(() {
        _preview = g;
        _error = g == null ? 'No group has that code. Check it with the person who shared it.' : null;
      });
    } catch (e) {
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _join() async {
    final uid = ref.read(currentUidProvider)!;
    setState(() => _busy = true);
    try {
      final result = await ref.read(groupRepositoryProvider).joinWithCode(_code.text, uid);
      if (!mounted) return;
      switch (result) {
        case JoinResult.joined:
        case JoinResult.alreadyMember:
          final g = _preview!;
          Navigator.of(context).pop();
          showSnack(context, result == JoinResult.joined ? 'You joined ${g.name}' : 'You\'re already in ${g.name}');
          push(context, GroupSpaceScreen(groupId: g.id));
        case JoinResult.notFound:
          setState(() => _error = 'That group no longer exists.');
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = ref.watch(currentUidProvider) ?? '';
    final g = _preview;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Join a group', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: ink(context))),
            const SizedBox(height: 6),
            Text('Ask a group owner for its code, then check it before you join.',
                style: TextStyle(fontSize: 14, color: muted(context))),
            const SizedBox(height: 18),
            Text('Group code', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
            const SizedBox(height: 8),
            TextField(
              controller: _code,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9\- ]')),
                LengthLimitingTextInputFormatter(8),
              ],
              onChanged: (_) => setState(() {
                _preview = null;
                _error = null;
              }),
              onSubmitted: (_) => _lookUp(),
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 1.5, color: ink(context)),
              decoration: InputDecoration(
                hintText: 'K7P-4QX',
                errorText: _error,
                prefixIcon: const Icon(LucideIcons.hash, size: 20),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(6),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: isDark(context) ? AppColors.primary.withValues(alpha: 0.2) : AppColors.tintLight,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: _busy ? null : _lookUp,
                    child: const Text('Preview'),
                  ),
                ),
              ),
            ),
            if (g != null) ...[
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: borderColor(context), width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GroupBadge(name: g.name, color: Color(g.colorValue), size: 48),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(g.name,
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: ink(context))),
                              Text(
                                '${g.memberIds.length} member${g.memberIds.length == 1 ? '' : 's'}'
                                '${g.createdAt == null ? '' : ' · Created ${shortDate(g.createdAt!)}'}',
                                style: TextStyle(fontSize: 12, color: muted(context)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (g.description.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(g.description, style: TextStyle(fontSize: 13, height: 1.55, color: muted(context))),
                    ],
                    if (g.isMember(uid)) ...[
                      const SizedBox(height: 12),
                      Text('You\'re already a member.',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: linkColor(context))),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: g == null || _busy ? null : _join,
                    child: Text(g != null && g.isMember(uid) ? 'Open group' : 'Join group'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
