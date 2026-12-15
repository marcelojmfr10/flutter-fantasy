import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/groups.providers.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';

class JoinGroupPage extends ConsumerStatefulWidget {
  const JoinGroupPage({super.key});

  @override
  ConsumerState<JoinGroupPage> createState() => _JoinGroupPageState();
}

class _JoinGroupPageState extends ConsumerState<JoinGroupPage> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.joinGroup,
      submitLabel: l10n.join,
      onSubmit: () async {
        await ref.read(groupsProvider).join.execute(_code.text);
        if (!context.mounted) return;
        showMessage(context, context.l10n.joined);
        Navigator.pop(context);
      },
      children: [
        TextFormField(
          controller: _code,
          maxLength: 6,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(labelText: l10n.groupCode),
          validator: requiredValidator(context),
        ),
      ],
    );
  }
}
