import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/presentation/l10n.dart';

class GoalsField extends StatelessWidget {
  const GoalsField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(2),
      ],
      decoration: InputDecoration(labelText: label),
      validator: (value) =>
          (value ?? '').isEmpty ? context.l10n.required : null,
    );
  }
}
