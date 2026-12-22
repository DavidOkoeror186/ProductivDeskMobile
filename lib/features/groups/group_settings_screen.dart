import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/group.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/groups/create_group_screen.dart';
import 'package:productiv_mobile/features/groups/members_screen.dart';
import 'package:productiv_mobile/ui/common.dart';

class GroupSettingsScreen extends ConsumerStatefulWidget {
  const GroupSettingsScreen({super.key, required this.groupId});
  final String groupId;

  @override
  ConsumerState<GroupSettingsScreen> createState() => _GroupSettingsScreenState();
}

class _GroupSettingsScreenState extends ConsumerState<GroupSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  int? _color;
  bool _loaded = false;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  void _load(Group g) {
    if (_loaded) return;
    _loaded = true;
    _name.text = g.name;
    _description.text = g.description;
    _color = g.colorValue;
  }

  Future<void> _save(Group g) async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(groupRepositoryProvider).updateGroup(
          g.copyWith(name: _name.text.trim(), description: _description.text.trim(), colorValue: _color));
      if (mounted) showSnack(context, 'Group updated');
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _leave(Group g, String uid) async {
    final ok = await confirmDialog(
      context,
      icon: LucideIcons.logOut,
      title: 'Leave ${g.name}?',
      message: 'You\'ll lose access to its tasks straight away. You can rejoin later with the group code.',
      confirmLabel: 'Leave group',
      cancelLabel: 'Stay',
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(groupRepositoryProvider).leaveGroup(g.id, uid);
      if (mounted) {
        Navigator.of(context).popUntil((r) => r.isFirst);
        showSnack(context, 'You left ${g.name}');
      }
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    }
  }

  Future<void> _delete(Group g) async {
    final ok = await confirmDialog(
      context,
      icon: LucideIcons.trash2,
      title: 'Delete ${g.name}?',
      message: 'This removes the group and all of its tasks for every member. This can\'t be undone.',
      confirmLabel: 'Delete group',
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(groupRepositoryProvider).deleteGroup(g);
      if (mounted) {
        Navigator.of(context).popUntil((r) => r.isFirst);
        showSnack(context, '${g.name} was deleted');
      }
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final groupAsync = ref.watch(groupProvider(widget.groupId));
    final uid = ref.watch(currentUidProvider) ?? '';
    final g = groupAsync.valueOrNull;
    if (g != null) _load(g);
    final owner = g?.isOwner(uid) ?? false;

    return Scaffold(
      body: SafeArea(
        child: g == null
            ? AsyncBody<Group?>(value: groupAsync, builder: (_) => const SizedBox())
            : Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                  children: [
                    ScreenHeader(
                      leading: const BackSquareButton(),
                      title: 'Group settings',
                      trailing: owner
                          ? FilledButton(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(72, 40),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                textStyle: const TextStyle(
                                    fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600),
                              ),
                              onPressed: _saving ? null : () => _save(g),
                              child: const Text('Save'),
                            )
                          : null,
                    ),
                    const SizedBox(height: 16),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GroupBadge(
                                  name: _name.text.isEmpty ? g.name : _name.text,
                                  color: Color(_color ?? g.colorValue),
                                  size: 60),
                              const SizedBox(width: 14),
                              Expanded(
                                child: _SmallField(
                                  label: 'Group name',
                                  controller: _name,
                                  enabled: owner,
                                  maxLength: 40,
                                  bold: true,
                                  onChanged: (_) => setState(() {}),
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty) ? 'Give the group a name' : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          _SmallField(
                            label: 'Description',
                            controller: _description,
                            enabled: owner,
                            maxLength: 200,
                            maxLines: 3,
                          ),
                          if (owner) ...[
                            const SizedBox(height: 14),
                            Text('Colour',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted(context))),
                            const SizedBox(height: 8),
                            ColorPickerRow(
                              selected: _color ?? g.colorValue,
                              onChanged: (c) => setState(() => _color = c),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SectionLabel('Group information'),
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                      child: Column(
                        children: [
                          ListRow(
                            title: 'Your role',
                            trailing: Tag(brandTag(context, owner ? 'Owner' : 'Member'), small: true),
                          ),
                          ListRow(
                            title: 'Members',
                            trailing: Text('${g.memberIds.length}',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: ink(context))),
                            onTap: () => push(context, MembersScreen(groupId: g.id)),
                          ),
                          ListRow(
                            title: 'Group code',
                            subtitle: 'Share it so people can join',
                            showDivider: false,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(GroupRepository.formatCode(g.code),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.6,
                                        color: ink(context))),
                                const SizedBox(width: 6),
                                Icon(LucideIcons.copy, size: 15, color: linkColor(context)),
                              ],
                            ),
                            onTap: () async {
                              await Clipboard.setData(ClipboardData(text: GroupRepository.formatCode(g.code)));
                              if (context.mounted) showSnack(context, 'Group code copied');
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SectionLabel('Danger zone', color: Color(0xFFC81E1E)),
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                      child: owner
                          ? ListRow(
                              title: 'Delete group',
                              subtitle: 'Removes it and its tasks for all members',
                              icon: LucideIcons.trash2,
                              destructive: true,
                              showDivider: false,
                              onTap: () => _delete(g),
                            )
                          : ListRow(
                              title: 'Leave group',
                              subtitle: 'You can rejoin later with the code',
                              icon: LucideIcons.logOut,
                              destructive: true,
                              showDivider: false,
                              onTap: () => _leave(g, uid),
                            ),
                    ),
                    if (owner) ...[
                      const SizedBox(height: 10),
                      Text(
                        'As the owner you can\'t leave. Delete the group instead.',
                        style: TextStyle(fontSize: 12, color: muted(context)),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

class _SmallField extends StatelessWidget {
  const _SmallField({
    required this.label,
    required this.controller,
    required this.enabled,
    required this.maxLength,
    this.maxLines = 1,
    this.bold = false,
    this.validator,
    this.onChanged,
  });
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final int maxLength;
  final int maxLines;
  final bool bold;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted(context))),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            enabled: enabled,
            maxLength: maxLength,
            minLines: 1,
            maxLines: maxLines,
            validator: validator,
            onChanged: onChanged,
            textCapitalization: TextCapitalization.sentences,
            style: TextStyle(fontSize: bold ? 15 : 14, fontWeight: bold ? FontWeight.w600 : FontWeight.w400),
            decoration: InputDecoration(
              counterText: '',
              isDense: true,
              fillColor: Theme.of(context).scaffoldBackgroundColor,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            ),
          ),
        ],
      );
}
