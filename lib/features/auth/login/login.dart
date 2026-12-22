import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/ui/common.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/data/repositories/auth_repository.dart';
import 'package:productiv_mobile/features/auth/login/forgot_password.dart';
import 'package:productiv_mobile/features/auth/sign%20up/signup1.dart';
import 'package:productiv_mobile/features/auth/widgets/auth_widgets.dart';
import 'package:productiv_mobile/widget/brand_mark.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      // On success the AuthGate swaps to the home screen.
      await ref.read(authRepositoryProvider).signIn(email: _email.text, password: _password.text);
    } on AuthFailure catch (e) {
      if (mounted) showErrorSnack(context, e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 48),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Align(alignment: Alignment.centerLeft, child: BrandMark(size: 56)),
                        const SizedBox(height: 20),
                        const AuthHeader(
                          title: 'Welcome back',
                          subtitle: 'Log in to pick up where your group left off.',
                        ),
                        const SizedBox(height: 32),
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
                          validator: (v) => (v == null || v.isEmpty) ? 'Enter your password' : null,
                          onSubmitted: (_) => _submit(),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => push(context, ForgotPasswordPage(initialEmail: _email.text)),
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        PrimaryButton(label: 'Log in', loading: _loading, onPressed: _submit),
                        const Spacer(),
                        const SizedBox(height: 24),
                        AuthFooterLink(
                          question: 'New to ProductivDesk?',
                          action: 'Create an account',
                          onTap: () => push(context, const SignUpPage1()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
