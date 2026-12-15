import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/presentation/remote_image.dart';
import '../../../teams/domain/entities/team.entity.dart';
import '../../domain/entities/match.entity.dart';

String formatMatchDate(BuildContext context, DateTime date) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
        .add_jm()
        .format(date.toLocal());

/// Local, marcador y visitante; cabe en 360 dp.
class MatchScore extends StatelessWidget {
  const MatchScore({
    super.key,
    required this.match,
    required this.goalsLocal,
    required this.goalsVisitor,
  });

  final Match match;
  final int? goalsLocal;
  final int? goalsVisitor;

  Widget _team(Team? team) => Expanded(
    child: Column(
      children: [
        RemoteImage(team?.image, size: 40, icon: Icons.flag_outlined),
        const SizedBox(height: 4),
        Text(
          team?.name ?? '',
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _team(match.local),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '${goalsLocal ?? '-'} : ${goalsVisitor ?? '-'}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        _team(match.visitor),
      ],
    );
  }
}
