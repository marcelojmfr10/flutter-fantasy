import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/accounts.providers.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await ref
        .read(accountsProvider)
        .changePassword
        .execute(_current.text, _next.text, _confirm.text);
    if (!mounted) return;
    showMessage(context, context.l10n.passwordChanged);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    InputDecoration decoration(String label) =>
        InputDecoration(labelText: label, errorMaxLines: 3);
    return FormPage(
      title: l10n.changePassword,
      onSubmit: _save,
      children: [
        TextFormField(
          controller: _current,
          obscureText: true,
          decoration: decoration(l10n.currentPassword),
          validator: requiredValidator(context),
        ),
        TextFormField(
          controller: _next,
          obscureText: true,
          decoration: decoration(l10n.newPassword),
          validator: newPasswordValidator(context),
        ),
        TextFormField(
          controller: _confirm,
          obscureText: true,
          decoration: decoration(l10n.confirmPassword),
          validator: (value) =>
              value == _next.text ? null : l10n.passwordMismatch,
        ),
      ],
    );
  }
}
