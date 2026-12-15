import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';
import '../providers/session.provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.login,
      submitLabel: l10n.login,
      // El router redirige cuando cambia la sesión.
      onSubmit: () =>
          ref.read(sessionProvider.notifier).login(_email.text, _password.text),
      footer: [
        TextButton(
          onPressed: () => context.go('/login/register'),
          child: Text(l10n.register),
        ),
        TextButton(
          onPressed: () => context.go('/login/recover-password'),
          child: Text(l10n.forgotPassword),
        ),
        TextButton(
          onPressed: () => context.go('/login/resend-confirmation'),
          child: Text(l10n.resendConfirmation),
        ),
      ],
      children: [
        TextFormField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: InputDecoration(labelText: l10n.email),
          validator: emailValidator(context),
        ),
        TextFormField(
          controller: _password,
          obscureText: true,
          autofillHints: const [AutofillHints.password],
          decoration: InputDecoration(labelText: l10n.password),
          validator: (value) =>
              (value ?? '').length < 6 ? l10n.passwordMin : null,
        ),
      ],
    );
  }
}
