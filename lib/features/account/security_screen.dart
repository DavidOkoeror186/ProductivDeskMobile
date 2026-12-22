import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/features/auth/widgets/auth_widgets.dart';
import 'package:productiv_mobile/ui/common.dart';

class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .changePassword(currentPassword: _current.text, newPassword: _new.text);
      if (mounted) {
        showSnack(context, 'Password updated');
        Navigator.of(context).pop();
      }
    } on AuthFailure catch (e) {
      if (mounted) showSnack(context, e.message);
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _reset() async {
    final email = ref.read(authStateProvider).valueOrNull?.email;
    if (email == null) return;
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(email);
      if (mounted) showSnack(context, 'Reset link sent to $email');
    } catch (e) {
      if (mounted) showSnack(context, friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            children: [
              const ScreenHeader(
                leading: BackSquareButton(),
                title: 'Security',
                subtitle: 'Change your password',
              ),
              const SizedBox(height: 24),
              PasswordField(
                label: 'Current password',
                controller: _current,
                textInputAction: TextInputAction.next,
                validator: (v) => (v == null || v.isEmpty) ? 'Enter your current password' : null,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: _reset, child: const Text('Forgot password?')),
              ),
              PasswordField(
                label: 'New password',
                controller: _new,
                autofillHints: const [AutofillHints.newPassword],
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  final base = AuthValidators.password(v);
                  if (base != null) return base;
                  if (v == _current.text) return 'Choose a different password from your current one';
                  return null;
                },
              ),
              const SizedBox(height: 10),
              PasswordStrengthMeter(password: _new.text),
              const SizedBox(height: 16),
              PasswordField(
                label: 'Confirm new password',
                controller: _confirm,
                autofillHints: const [AutofillHints.newPassword],
                onSubmitted: (_) => _save(),
                validator: (v) => v != _new.text ? 'Passwords don\'t match' : null,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(label: 'Update password', loading: _saving, onPressed: _saving ? null : _save),
      ),
    );
  }
}
