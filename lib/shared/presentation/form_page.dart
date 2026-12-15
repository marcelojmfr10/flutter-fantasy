import 'package:flutter/material.dart';

import 'feedback.dart';
import 'l10n.dart';

/// Pantalla de formulario: valida, envía, muestra errores y bloquea el botón.
class FormPage extends StatefulWidget {
  const FormPage({
    super.key,
    required this.title,
    required this.children,
    required this.onSubmit,
    this.submitLabel,
    this.footer = const [],
    this.enabled = true,
  });

  final String title;
  final String? submitLabel;
  final List<Widget> children;
  final List<Widget> footer;
  final bool enabled;
  final Future<void> Function() onSubmit;

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _sending = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sending = true);
    try {
      await widget.onSubmit();
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final child in widget.children)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: child,
                  ),
                FilledButton(
                  onPressed: _sending || !widget.enabled ? null : _submit,
                  child: _sending
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(widget.submitLabel ?? context.l10n.save),
                ),
                ...widget.footer,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
