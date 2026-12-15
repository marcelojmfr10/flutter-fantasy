import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../accounts/presentation/providers/session.provider.dart';
import '../../../app/composition/core.providers.dart';
import '../../../app/composition/groups.providers.dart';
import '../../../app/composition/predictions.providers.dart';
import '../../../matches/presentation/widgets/lock_timer.dart';
import '../../../matches/presentation/widgets/match_score.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../domain/entities/prediction.entity.dart';
import '../pages/match_predictions_page.dart';
import '../pages/prediction_edit_page.dart';

class PredictionsTab extends ConsumerStatefulWidget {
  const PredictionsTab({super.key, required this.groupId});

  final int groupId;

  @override
  ConsumerState<PredictionsTab> createState() => _PredictionsTabState();
}

class _PredictionsTabState extends ConsumerState<PredictionsTab>
    with AutomaticKeepAliveClientMixin {
  final _list = PagedListController();
  final _lockTimer = LockTimer();
  final _lockTimes = <int, DateTime>{};
  bool _canPredict = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _lockTimer.cancel();
    _list.dispose();
    super.dispose();
  }

  Future<PagedResult<Prediction>> _load(int page, String filter) async {
    final email = ref.read(sessionProvider).value!.email;
    // Al recargar se vuelve a comprobar si el administrador ya lo activó.
    if (page == 1) {
      final active = await ref
          .read(groupsProvider)
          .checkMemberActive
          .execute(widget.groupId, email);
      if (mounted) setState(() => _canPredict = active);
    }
    final result = await ref
        .read(predictionsProvider)
        .getPage
        .execute(PageRequest(id: widget.groupId, page: page, filter: filter));
    if (mounted) _scheduleLock(result.items);
    return result;
  }

  void _scheduleLock(List<Prediction> items) {
    for (final item in items) {
      if (!item.match.hasScore) _lockTimes[item.matchId] = item.match.lockAt;
    }
    _lockTimer.schedule(
      _lockTimes.values,
      ref.read(clockProvider).nowUtc(),
      () {
        if (mounted) setState(() {});
      },
    );
  }

  Future<void> _edit(Prediction prediction) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PredictionEditPage(predictionId: prediction.id),
      ),
    );
    _list.reload();
  }

  Future<void> _watch(Prediction prediction) => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => MatchPredictionsPage(
        groupId: widget.groupId,
        matchId: prediction.matchId,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    return Column(
      children: [
        if (!_canPredict)
          MaterialBanner(
            content: Text(l10n.userNotActive),
            actions: [
              TextButton(onPressed: _list.reload, child: Text(l10n.retry)),
            ],
          ),
        Expanded(
          child: PagedListView<Prediction>(
            controller: _list,
            load: _load,
            itemBuilder: (context, prediction) {
              final match = prediction.match;
              final locked = match.isLocked(ref.read(clockProvider).nowUtc());
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(formatMatchDate(context, match.date)),
                      const SizedBox(height: 8),
                      MatchScore(
                        match: match,
                        goalsLocal: prediction.goalsLocal,
                        goalsVisitor: prediction.goalsVisitor,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.points('${prediction.points ?? '-'}'),
                            ),
                          ),
                          if (locked)
                            TextButton.icon(
                              onPressed: () => _watch(prediction),
                              icon: const Icon(Icons.visibility),
                              label: Text(l10n.watchPredictions),
                            )
                          else
                            TextButton.icon(
                              onPressed: _canPredict
                                  ? () => _edit(prediction)
                                  : () => showMessage(
                                      context,
                                      l10n.userNotActive,
                                    ),
                              icon: const Icon(Icons.edit),
                              label: Text(l10n.edit),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
