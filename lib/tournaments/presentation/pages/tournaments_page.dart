import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/tournaments.providers.dart';
import '../../../app/presentation/app_scaffold.dart';
import '../../../matches/presentation/pages/matches_page.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/actions_menu.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/tournament.entity.dart';
import 'tournament_form_page.dart';
import 'tournament_teams_page.dart';

class TournamentsPage extends ConsumerStatefulWidget {
  const TournamentsPage({super.key});

  @override
  ConsumerState<TournamentsPage> createState() => _TournamentsPageState();
}

class _TournamentsPageState extends ConsumerState<TournamentsPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  /// Abre una subpantalla y recarga: pueden haber cambiado datos o conteos.
  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _list.reload();
  }

  Future<void> _delete(Tournament tournament) async {
    if (!await confirm(context, context.l10n.confirmDelete(tournament.name))) {
      return;
    }
    try {
      await ref.read(tournamentsProvider).delete.execute(tournament.id);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.tournaments,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.create,
        onPressed: () => _open(const TournamentFormPage()),
        child: const Icon(Icons.add),
      ),
      body: PagedListView<Tournament>(
        controller: _list,
        load: (page, filter) => ref
            .read(tournamentsProvider)
            .getPage
            .execute(PageRequest(page: page, filter: filter)),
        itemBuilder: (context, tournament) => ListTile(
          leading: RemoteImage(tournament.image, icon: Icons.emoji_events),
          title: Text(tournament.name),
          subtitle: Text(
            '${tournament.isActive ? l10n.active : l10n.inactive} · '
            '${l10n.teamsCount(tournament.teamsCount)} · '
            '${l10n.matchesCount(tournament.matchesCount)}',
          ),
          onTap: () => _open(MatchesPage(tournament: tournament)),
          trailing: ActionsMenu([
            (
              Icons.shield_outlined,
              l10n.teams,
              () => _open(TournamentTeamsPage(tournament: tournament)),
            ),
            (
              Icons.sports_soccer,
              l10n.matches,
              () => _open(MatchesPage(tournament: tournament)),
            ),
            (
              Icons.edit,
              l10n.edit,
              () => _open(TournamentFormPage(tournament: tournament)),
            ),
            (Icons.delete, l10n.delete, () => _delete(tournament)),
          ]),
        ),
      ),
    );
  }
}
