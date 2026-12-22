import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/app_user.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/groups/add_members_screen.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Standalone members page (from group settings).
class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key, required this.groupId});
  final String groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupProvider(groupId)).valueOrNull;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: [
            ScreenHeader(
              leading: const BackSquareButton(),
              title: 'Members',
              subtitle: group == null ? null : '${group.name} · ${group.memberIds.length} people',
            ),
            const SizedBox(height: 16),
            if (group != null) MembersList(group: group, searchable: true),
          ],
        ),
      ),
    );
  }
}

/// Member rows with open-task counts; the owner can remove people.
class MembersList extends ConsumerStatefulWidget {
  const MembersList({super.key, required this.group, this.searchable = false});
  final Group group;
  final bool searchable;

  @override
  ConsumerState<MembersList> createState() => _MembersListState();
}

class _MembersListState extends ConsumerState<MembersList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final uid = ref.watch(currentUidProvider) ?? '';
    final membersAsync = ref.watch(groupMembersProvider(group.id));
    final tasks = ref.watch(groupTasksProvider(group.id)).valueOrNull ?? const [];
    final isOwner = group.isOwner(uid);

    int openFor(String id) => tasks.where((t) => !t.completed && t.isAssignedTo(id)).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.searchable) ...[
          SearchField(hint: 'Search members', onChanged: (v) => setState(() => _query = v.toLowerCase())),
          const SizedBox(height: 16),
        ],
        if (isOwner) ...[
          OutlinedButton.icon(
            icon: const Icon(LucideIcons.userPlus, size: 18),
            label: const Text('Add members'),
            onPressed: () => push(context, AddMembersScreen(groupId: group.id)),
          ),
          const SizedBox(height: 12),
        ],
        AsyncBody<List<AppUser>>(
          value: membersAsync,
          builder: (members) {
            // Owner first, then you, then alphabetical.
            final shown = members.where((m) => m.displayName.toLowerCase().contains(_query)).toList()
              ..sort((a, b) {
                int rank(AppUser m) => group.isOwner(m.uid) ? 0 : (m.uid == uid ? 1 : 2);
                final r = rank(a).compareTo(rank(b));
                return r != 0 ? r : a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase());
              });
            return AppCard(
              padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
              child: Column(
                children: [
                  for (final (i, m) in shown.indexed)
                    Container(
                      constraints: const BoxConstraints(minHeight: 62),
                      decoration: BoxDecoration(
                        border: i == shown.length - 1
                            ? null
                            : Border(bottom: BorderSide(color: borderColor(context))),
                      ),
                      child: Row(
                        children: [
                          Avatar(name: m.displayName, seed: m.uid),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m.uid == uid ? '${m.displayName} (you)' : m.displayName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: ink(context))),
                                Text(_openLabel(openFor(m.uid)),
                                    style: TextStyle(fontSize: 12, color: muted(context))),
                              ],
                            ),
                          ),
                          if (group.isOwner(m.uid)) Tag(brandTag(context, 'Owner'), small: true),
                          if (isOwner && m.uid != uid)
                            PopupMenuButton<String>(
                              tooltip: 'Options for ${m.displayName}',
                              icon: Icon(LucideIcons.ellipsisVertical, size: 18, color: muted(context)),
                              color: cardColor(context),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              onSelected: (_) => _remove(m),
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'remove',
                                  child: Row(children: [
                                    Icon(LucideIcons.userMinus, size: 18, color: Color(0xFFC81E1E)),
                                    SizedBox(width: 10),
                                    Text('Remove from group', style: TextStyle(color: Color(0xFFC81E1E))),
                                  ]),
                                ),
                              ],
                            )
                          else
                            const SizedBox(width: 12),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  static String _openLabel(int n) => n == 0 ? 'No open tasks' : '$n open task${n == 1 ? '' : 's'}';

  Future<void> _remove(AppUser m) async {
    final ok = await confirmDialog(
      context,
      icon: LucideIcons.userMinus,
      title: 'Remove ${m.displayName}?',
      message: 'They\'ll lose access to ${widget.group.name} and its tasks. They can rejoin with the group code.',
      confirmLabel: 'Remove',
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(groupRepositoryProvider).removeMember(widget.group.id, m.uid);
      if (mounted) showSnack(context, '${m.displayName} was removed');
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    }
  }
}
