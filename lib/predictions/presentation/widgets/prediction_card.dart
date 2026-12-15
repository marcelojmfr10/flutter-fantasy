import 'package:flutter/material.dart';

import '../../../matches/presentation/widgets/match_score.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/prediction.entity.dart';

/// Marcador real frente al pronosticado (balance y pronósticos de otros).
class PredictionResultCard extends StatelessWidget {
  const PredictionResultCard(
    this.prediction, {
    super.key,
    this.showUser = false,
  });

  final Prediction prediction;
  final bool showUser;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final match = prediction.match;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            if (showUser)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: RemoteImage(
                  prediction.userPhoto,
                  icon: Icons.person,
                  circle: true,
                ),
                title: Text(prediction.userName),
              )
            else
              Text(formatMatchDate(context, match.date)),
            MatchScore(
              match: match,
              goalsLocal: match.goalsLocal,
              goalsVisitor: match.goalsVisitor,
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.predictedScore}: ${prediction.goalsLocal ?? '-'} : '
              '${prediction.goalsVisitor ?? '-'} · '
              '${l10n.points('${prediction.points ?? '-'}')}',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
