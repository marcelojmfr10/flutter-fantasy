import 'package:flutter/widgets.dart';

import '../domain/value_objects/validation_rules.dart';
import 'l10n.dart';

FormFieldValidator<String> requiredValidator(BuildContext context) =>
    (value) => (value ?? '').trim().isEmpty ? context.l10n.required : null;

FormFieldValidator<String> emailValidator(BuildContext context) =>
    (value) => isValidEmail(value ?? '') ? null : context.l10n.invalidEmail;

FormFieldValidator<String> newPasswordValidator(BuildContext context) =>
    (value) =>
        isValidPassword(value ?? '') ? null : context.l10n.passwordPolicy;
