import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/tournaments.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/tournament.entity.dart';
import '../../domain/entities/tournament_team.entity.dart';
import 'add_tournament_team_page.dart';

class TournamentTeamsPage extends ConsumerStatefulWidget {
  const TournamentTeamsPage({super.key, required this.tournament});

  final Tournament tournament;

  @override
  ConsumerState<TournamentTeamsPage> createState() =>
      _TournamentTeamsPageState();
}

class _TournamentTeamsPageState extends ConsumerState<TournamentTeamsPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AddTournamentTeamPage(tournamentId: widget.tournament.id),
      ),
    );
    if (saved ?? false) _list.reload();
  }

  Future<void> _remove(TournamentTeam item) async {
    if (!await confirm(context, context.l10n.confirmDelete(item.team.name))) {
      return;
    }
    try {
      await ref.read(tournamentsProvider).removeTeam.execute(item.id);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text('${l10n.teams} · ${widget.tournament.name}')),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.addTeam,
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
      body: PagedListView<TournamentTeam>(
        controller: _list,
        load: (page, filter) => ref
            .read(tournamentsProvider)
            .getTeams
            .execute(
              PageRequest(id: widget.tournament.id, page: page, filter: filter),
            ),
        itemBuilder: (context, item) => ListTile(
          leading: RemoteImage(item.team.image, icon: Icons.shield_outlined),
          title: Text(item.team.name),
          trailing: IconButton(
            tooltip: l10n.delete,
            onPressed: () => _remove(item),
            icon: const Icon(Icons.delete),
          ),
        ),
      ),
    );
  }
}
