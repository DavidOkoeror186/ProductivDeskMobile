import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/group_repository.dart';
import 'package:productiv_mobile/features/groups/group_space_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Create a group: name, description, colour. Members join with the code
/// shown afterwards (icons and private/public groups were cut).
class CreateGroupScreen extends ConsumerStatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  int _color = groupPalette.first.toARGB32();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(groupRepositoryProvider);
      final id = await repo.createGroup(
        ownerId: ref.read(currentUidProvider)!,
        name: _name.text,
        description: _description.text,
        colorValue: _color,
      );
      final group = await repo.watchGroup(id).firstWhere((g) => g != null);
      if (!mounted) return;
      await showModalBottomSheet(
        context: context,
        showDragHandle: true,
        isDismissible: false,
        backgroundColor: cardColor(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        builder: (context) => _ShareCodeSheet(name: group!.name, code: group.code),
      );
      if (mounted) Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => GroupSpaceScreen(groupId: id)));
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            children: [
              const ScreenHeader(
                leading: BackSquareButton(icon: LucideIcons.x, tooltip: 'Close'),
                title: 'Create group',
                centered: true,
                trailing: SizedBox(width: 44),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  GroupBadge(
                    name: _name.text.trim().isEmpty ? 'G' : _name.text,
                    color: Color(_color),
                    size: 80,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Group colour',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink(context))),
                        const SizedBox(height: 2),
                        Text('Its tasks use this colour too.', style: TextStyle(fontSize: 13, color: muted(context))),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ColorPickerRow(selected: _color, onChanged: (c) => setState(() => _color = c)),
              const SizedBox(height: 24),
              Text('Group name', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
              const SizedBox(height: 8),
              TextFormField(
                controller: _name,
                maxLength: 40,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(hintText: 'e.g. Final-year project', counterText: ''),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Give the group a name' : null,
              ),
              const SizedBox(height: 18),
              Text('Description', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
              const SizedBox(height: 8),
              TextFormField(
                controller: _description,
                maxLength: 200,
                minLines: 3,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(hintText: 'What is this group for? (optional)'),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark(context) ? AppColors.primary.withValues(alpha: 0.12) : AppColors.tintLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(LucideIcons.hash, size: 18, color: linkColor(context)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'You\'ll get a 6-character code. Share it and people join instantly. You can remove anyone later.',
                        style: TextStyle(fontSize: 13, height: 1.5, color: ink(context)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: FilledButton(
          onPressed: _saving ? null : _create,
          child: _saving
              ? const SizedBox.square(
                  dimension: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
              : const Text('Create group'),
        ),
      ),
    );
  }
}

class ColorPickerRow extends StatelessWidget {
  const ColorPickerRow({super.key, required this.selected, required this.onChanged});
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final c in groupPalette)
            Semantics(
              button: true,
              selected: c.toARGB32() == selected,
              label: 'Colour',
              child: GestureDetector(
                onTap: () => onChanged(c.toARGB32()),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: c.toARGB32() == selected ? ink(context) : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: c.toARGB32() == selected ? const Icon(LucideIcons.check, color: Colors.white, size: 16) : null,
                ),
              ),
            ),
        ],
      );
}

class _ShareCodeSheet extends StatelessWidget {
  const _ShareCodeSheet({required this.name, required this.code});
  final String name;
  final String code;

  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('$name is ready',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: ink(context))),
              const SizedBox(height: 6),
              Text('Share this code so your teammates can join.',
                  style: TextStyle(fontSize: 14, color: muted(context))),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: isDark(context) ? AppColors.primary.withValues(alpha: 0.12) : AppColors.tintLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  GroupRepository.formatCode(code),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w600, letterSpacing: 4, color: linkColor(context)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                      icon: const Icon(LucideIcons.copy, size: 18),
                      label: const Text('Copy code'),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: GroupRepository.formatCode(code)));
                        if (context.mounted) showSnack(context, 'Group code copied');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Open group'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}
