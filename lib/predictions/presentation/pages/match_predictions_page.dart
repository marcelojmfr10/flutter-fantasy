import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/predictions.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../domain/entities/prediction.entity.dart';
import '../widgets/prediction_card.dart';

class MatchPredictionsPage extends ConsumerWidget {
  const MatchPredictionsPage({
    super.key,
    required this.groupId,
    required this.matchId,
  });

  final int groupId;
  final int matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.watchPredictions)),
      body: PagedListView<Prediction>(
        load: (page, filter) => ref
            .read(predictionsProvider)
            .getByMatch
            .execute(
              PageRequest(
                id: groupId,
                id2: matchId,
                page: page,
                filter: filter,
              ),
            ),
        itemBuilder: (context, prediction) =>
            PredictionResultCard(prediction, showUser: true),
      ),
    );
  }
}
