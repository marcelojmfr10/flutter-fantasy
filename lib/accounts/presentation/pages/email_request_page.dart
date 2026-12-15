import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/accounts.providers.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';

enum EmailRequest { recoverPassword, resendConfirmation }

/// Pide un correo al API (recuperar contraseña o reenviar confirmación).
/// El enlace del correo abre la web; la app no lo intercepta.
class EmailRequestPage extends ConsumerStatefulWidget {
  const EmailRequestPage(this.request, {super.key});

  final EmailRequest request;

  @override
  ConsumerState<EmailRequestPage> createState() => _EmailRequestPageState();
}

class _EmailRequestPageState extends ConsumerState<EmailRequestPage> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final accounts = ref.read(accountsProvider);
    final language = Localizations.localeOf(context).languageCode;
    switch (widget.request) {
      case EmailRequest.recoverPassword:
        await accounts.recoverPassword.execute(_email.text, language);
      case EmailRequest.resendConfirmation:
        await accounts.resendConfirmation.execute(_email.text, language);
    }
    if (!mounted) return;
    showMessage(context, context.l10n.emailSent);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: switch (widget.request) {
        EmailRequest.recoverPassword => l10n.recoverPassword,
        EmailRequest.resendConfirmation => l10n.resendConfirmation,
      },
      submitLabel: l10n.send,
      onSubmit: _send,
      children: [
        TextFormField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: l10n.email),
          validator: emailValidator(context),
        ),
      ],
    );
  }
}
