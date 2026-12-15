import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/core.providers.dart';
import '../../../app/composition/predictions.providers.dart';
import '../../../matches/presentation/widgets/goals_field.dart';
import '../../../matches/presentation/widgets/lock_timer.dart';
import '../../../matches/presentation/widgets/match_score.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../domain/entities/prediction.entity.dart';

class PredictionEditPage extends ConsumerWidget {
  const PredictionEditPage({super.key, required this.predictionId});

  final int predictionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncLoader(
      load: () => ref.read(predictionsProvider).getById.execute(predictionId),
      builder: (context, prediction) => _PredictionForm(prediction),
    );
  }
}

class _PredictionForm extends ConsumerStatefulWidget {
  const _PredictionForm(this.prediction);

  final Prediction prediction;

  @override
  ConsumerState<_PredictionForm> createState() => _PredictionFormState();
}

class _PredictionFormState extends ConsumerState<_PredictionForm> {
  late final _local = TextEditingController(
    text: widget.prediction.goalsLocal?.toString(),
  );
  late final _visitor = TextEditingController(
    text: widget.prediction.goalsVisitor?.toString(),
  );
  final _lockTimer = LockTimer();

  @override
  void initState() {
    super.initState();
    _lockTimer.schedule(
      [widget.prediction.match.lockAt],
      ref.read(clockProvider).nowUtc(),
      () {
        if (mounted) setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _lockTimer.cancel();
    _local.dispose();
    _visitor.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await ref
        .read(predictionsProvider)
        .update
        .execute(
          widget.prediction,
          goalsLocal: int.parse(_local.text),
          goalsVisitor: int.parse(_visitor.text),
        );
    if (!mounted) return;
    showMessage(context, context.l10n.savedOk);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final match = widget.prediction.match;
    final locked = match.isLocked(ref.read(clockProvider).nowUtc());
    return FormPage(
      title: l10n.prediction,
      enabled: !locked,
      onSubmit: _save,
      children: [
        Text(formatMatchDate(context, match.date), textAlign: TextAlign.center),
        MatchScore(
          match: match,
          goalsLocal: match.goalsLocal,
          goalsVisitor: match.goalsVisitor,
        ),
        if (locked) Text(l10n.locked, textAlign: TextAlign.center),
        Row(
          children: [
            Expanded(
              child: GoalsField(
                label: l10n.goalsLocal,
                controller: _local,
                enabled: !locked,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GoalsField(
                label: l10n.goalsVisitor,
                controller: _visitor,
                enabled: !locked,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
