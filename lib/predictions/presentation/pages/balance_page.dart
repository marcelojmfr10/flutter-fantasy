import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/predictions.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../domain/entities/position.entity.dart';
import '../../domain/entities/prediction.entity.dart';
import '../widgets/prediction_card.dart';

class BalancePage extends ConsumerWidget {
  const BalancePage({super.key, required this.groupId, required this.position});

  final int groupId;
  final Position position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('${context.l10n.balance} · ${position.name}')),
      body: PagedListView<Prediction>(
        load: (page, filter) => ref
            .read(predictionsProvider)
            .getBalance
            .execute(
              PageRequest(
                id: groupId,
                email: position.email,
                page: page,
                filter: filter,
              ),
            ),
        itemBuilder: (context, prediction) => PredictionResultCard(prediction),
      ),
    );
  }
}
