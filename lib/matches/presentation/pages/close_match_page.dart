import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/matches.providers.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../domain/entities/match.entity.dart';
import '../widgets/goals_field.dart';
import '../widgets/match_score.dart';

class CloseMatchPage extends ConsumerStatefulWidget {
  const CloseMatchPage({super.key, required this.match});

  final Match match;

  @override
  ConsumerState<CloseMatchPage> createState() => _CloseMatchPageState();
}

class _CloseMatchPageState extends ConsumerState<CloseMatchPage> {
  final _local = TextEditingController();
  final _visitor = TextEditingController();

  @override
  void dispose() {
    _local.dispose();
    _visitor.dispose();
    super.dispose();
  }

  Future<void> _close() async {
    if (!await confirm(context, context.l10n.closeMatchWarning)) return;
    await ref
        .read(matchesProvider)
        .close
        .execute(
          widget.match,
          int.parse(_local.text),
          int.parse(_visitor.text),
        );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.closeMatch,
      onSubmit: _close,
      children: [
        MatchScore(match: widget.match, goalsLocal: null, goalsVisitor: null),
        Row(
          children: [
            Expanded(
              child: GoalsField(label: l10n.goalsLocal, controller: _local),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GoalsField(label: l10n.goalsVisitor, controller: _visitor),
            ),
          ],
        ),
      ],
    );
  }
}
