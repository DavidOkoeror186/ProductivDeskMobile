import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/features/auth/widgets/auth_widgets.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

/// Single-step sign-up: name, email, password. (Date of birth, gender,
/// country and profile photo were cut; see docs/AUDIT_AND_PLAN.md.)
class SignUpPage1 extends ConsumerStatefulWidget {
  const SignUpPage1({super.key});

  @override
  ConsumerState<SignUpPage1> createState() => _SignUpPage1State();
}

class _SignUpPage1State extends ConsumerState<SignUpPage1> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [_first, _last, _email, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      // On success the AuthGate pops this page and shows the home screen.
      await ref.read(authRepositoryProvider).signUp(
            displayName: '${_first.text.trim()} ${_last.text.trim()}',
            email: _email.text,
            password: _password.text,
          );
    } on AuthFailure catch (e) {
      if (mounted) showErrorSnack(context, e.message);
    } catch (e) {
      // Account created but the profile write failed (e.g. offline).
      if (mounted) showErrorSnack(context, 'Your account was created, but saving your profile failed.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final passwordsMatch = _confirm.text.isNotEmpty && _confirm.text == _password.text;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(LucideIcons.chevronLeft),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AuthHeader(
                    title: 'Create your account',
                    subtitle: 'Your name is how teammates will see you in groups.',
                  ),
                  const SizedBox(height: 28),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: LabeledField(
                          label: 'First name',
                          controller: _first,
                          textCapitalization: TextCapitalization.words,
                          autofillHints: const [AutofillHints.givenName],
                          validator: (v) => AuthValidators.name(v, 'first name'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: LabeledField(
                          label: 'Last name',
                          controller: _last,
                          textCapitalization: TextCapitalization.words,
                          autofillHints: const [AutofillHints.familyName],
                          validator: (v) => AuthValidators.name(v, 'last name'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LabeledField(
                    label: 'Email address',
                    controller: _email,
                    icon: LucideIcons.mail,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    validator: AuthValidators.email,
                  ),
                  const SizedBox(height: 16),
                  PasswordField(
                    label: 'Password',
                    controller: _password,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newPassword],
                    validator: AuthValidators.password,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 8),
                  PasswordStrengthMeter(password: _password.text),
                  const SizedBox(height: 16),
                  PasswordField(
                    label: 'Confirm password',
                    controller: _confirm,
                    autofillHints: const [AutofillHints.newPassword],
                    validator: (v) => v != _password.text ? 'Passwords don\'t match' : null,
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) => _submit(),
                    suffix: passwordsMatch
                        ? const Icon(LucideIcons.check, color: AppColors.success, semanticLabel: 'Passwords match')
                        : null,
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(label: 'Create account', loading: _loading, onPressed: _submit),
                  const SizedBox(height: 12),
                  AuthFooterLink(
                    question: 'Already have an account?',
                    action: 'Log in',
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

