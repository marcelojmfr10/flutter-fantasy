import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/matches.providers.dart';
import '../../../app/composition/tournaments.providers.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../teams/domain/entities/team.entity.dart';
import '../../domain/entities/match.entity.dart';
import '../../domain/entities/match_input.entity.dart';
import '../widgets/match_score.dart';

class MatchFormPage extends ConsumerStatefulWidget {
  const MatchFormPage({super.key, required this.tournamentId, this.match});

  final int tournamentId;
  final Match? match;

  @override
  ConsumerState<MatchFormPage> createState() => _MatchFormPageState();
}

class _MatchFormPageState extends ConsumerState<MatchFormPage> {
  /// Hora local; el repositorio la envía en UTC.
  late DateTime _date = widget.match?.date.toLocal() ?? DateTime.now();
  late int? _localId = widget.match?.localId;
  late int? _visitorId = widget.match?.visitorId;
  late bool _active = widget.match?.isActive ?? true;

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null) return;
    setState(() {
      _date = DateTime(
        date.year,
        date.month,
        date.day,
        _date.hour,
        _date.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_date),
    );
    if (time == null) return;
    setState(() {
      _date = DateTime(
        _date.year,
        _date.month,
        _date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _save() async {
    await ref
        .read(matchesProvider)
        .save
        .execute(
          MatchInput(
            id: widget.match?.id,
            tournamentId: widget.tournamentId,
            date: _date.toUtc(),
            localId: _localId ?? 0,
            visitorId: _visitorId ?? 0,
            isActive: _active,
          ),
        );
    if (mounted) Navigator.pop(context, true);
  }

  Widget _teamField(
    String label,
    List<Team> teams,
    int? value,
    ValueChanged<int?> onChanged,
  ) => DropdownButtonFormField<int>(
    initialValue: teams.any((t) => t.id == value) ? value : null,
    isExpanded: true,
    decoration: InputDecoration(labelText: label),
    items: [
      for (final team in teams)
        DropdownMenuItem(value: team.id, child: Text(team.name)),
    ],
    onChanged: onChanged,
    validator: (id) => id == null ? context.l10n.required : null,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AsyncLoader(
      load: () => ref
          .read(tournamentsProvider)
          .getTeamsCombo
          .execute(widget.tournamentId),
      builder: (context, teams) => FormPage(
        title: widget.match == null ? l10n.newMatch : l10n.editMatch,
        onSubmit: _save,
        children: [
          Text(formatMatchDate(context, _date), textAlign: TextAlign.center),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.event),
                  label: Text(l10n.date),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickTime,
                  icon: const Icon(Icons.schedule),
                  label: Text(l10n.time),
                ),
              ),
            ],
          ),
          _teamField(l10n.localTeam, teams, _localId, (id) => _localId = id),
          _teamField(
            l10n.visitorTeam,
            teams,
            _visitorId,
            (id) => _visitorId = id,
          ),
          SwitchListTile(
            title: Text(l10n.matchActive),
            value: _active,
            onChanged: (value) => setState(() => _active = value),
          ),
        ],
      ),
    );
  }
}
