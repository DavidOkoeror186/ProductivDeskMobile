import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/auth/widgets/auth_widgets.dart';
import 'package:productiv_mobile/ui/common.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final name = ref.read(currentUserProfileProvider).valueOrNull?.displayName ??
        ref.read(authStateProvider).valueOrNull?.displayName ??
        '';
    final parts = name.trim().split(RegExp(r'\s+'));
    _first.text = parts.isEmpty ? '' : parts.first;
    _last.text = parts.length > 1 ? parts.sublist(1).join(' ') : '';
  }

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .updateDisplayName('${_first.text.trim()} ${_last.text.trim()}'.trim());
      if (mounted) {
        showSnack(context, 'Profile updated');
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final name = '${_first.text} ${_last.text}'.trim();
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            children: [
              const ScreenHeader(leading: BackSquareButton(), title: 'My profile'),
              const SizedBox(height: 24),
              Center(child: Avatar(name: name.isEmpty ? '?' : name, seed: user?.uid ?? '', size: 88)),
              const SizedBox(height: 8),
              Text('Photos are coming soon',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: muted(context))),
              const SizedBox(height: 24),
              LabeledField(
                label: 'First name',
                controller: _first,
                icon: LucideIcons.user,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                validator: (v) => AuthValidators.name(v, 'first name'),
              ),
              const SizedBox(height: 16),
              LabeledField(
                label: 'Last name',
                controller: _last,
                icon: LucideIcons.user,
                textCapitalization: TextCapitalization.words,
                validator: (v) => AuthValidators.name(v, 'last name'),
                onSubmitted: (_) => _save(),
              ),
              const SizedBox(height: 16),
              Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
              const SizedBox(height: 8),
              TextFormField(
                initialValue: user?.email ?? '',
                enabled: false,
                decoration: const InputDecoration(prefixIcon: Icon(LucideIcons.mail, size: 20)),
              ),
              const SizedBox(height: 6),
              Text('Email can\'t be changed yet.', style: TextStyle(fontSize: 12, color: muted(context))),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(label: 'Save changes', loading: _saving, onPressed: _saving ? null : _save),
      ),
    );
  }
}
