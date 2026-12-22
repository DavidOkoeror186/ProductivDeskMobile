import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/features/auth/widgets/auth_widgets.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key, this.initialEmail = ''});
  final String initialEmail;

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.initialEmail.trim());
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(_email.text);
      if (mounted) setState(() => _sent = true);
    } on AuthFailure catch (e) {
      // Don't reveal whether an account exists for this email.
      if (e.message == AuthRepository.messageFor('user-not-found')) {
        if (mounted) setState(() => _sent = true);
      } else if (mounted) {
        showErrorSnack(context, e.message);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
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
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: _sent
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.tintLight,
                        child: Icon(LucideIcons.mailCheck, color: AppColors.link),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AuthHeader(
                      title: 'Check your email',
                      subtitle:
                          'If an account exists for ${_email.text.trim()}, we\'ve sent a link to reset your password.',
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(label: 'Back to log in', onPressed: () => Navigator.of(context).pop()),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => setState(() => _sent = false),
                      child: Text('Use a different email', style: TextStyle(color: scheme.onSurfaceVariant)),
                    ),
                  ],
                )
              : Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AuthHeader(
                        title: 'Reset your password',
                        subtitle: 'Enter the email you signed up with and we\'ll send you a reset link.',
                      ),
                      const SizedBox(height: 32),
                      LabeledField(
                        label: 'Email address',
                        controller: _email,
                        icon: LucideIcons.mail,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.email],
                        validator: AuthValidators.email,
                        onSubmitted: (_) => _submit(),
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(label: 'Send reset link', loading: _loading, onPressed: _submit),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
