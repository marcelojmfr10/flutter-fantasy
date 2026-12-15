import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/matches.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/actions_menu.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../tournaments/domain/entities/tournament.entity.dart';
import '../../domain/entities/match.entity.dart';
import '../widgets/match_score.dart';
import 'close_match_page.dart';
import 'match_form_page.dart';

class MatchesPage extends ConsumerStatefulWidget {
  const MatchesPage({super.key, required this.tournament});

  final Tournament tournament;

  @override
  ConsumerState<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends ConsumerState<MatchesPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _open(Widget page) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (saved ?? false) _list.reload();
  }

  Future<void> _delete(Match match) async {
    final name = '${match.local?.name} - ${match.visitor?.name}';
    if (!await confirm(context, context.l10n.confirmDelete(name))) return;
    try {
      await ref.read(matchesProvider).delete.execute(match.id);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tournamentId = widget.tournament.id;
    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.matches} · ${widget.tournament.name}'),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.newMatch,
        onPressed: () => _open(MatchFormPage(tournamentId: tournamentId)),
        child: const Icon(Icons.add),
      ),
      body: PagedListView<Match>(
        controller: _list,
        load: (page, filter) => ref
            .read(matchesProvider)
            .getPage
            .execute(PageRequest(id: tournamentId, page: page, filter: filter)),
        itemBuilder: (context, match) => Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${formatMatchDate(context, match.date)} · '
                        '${match.isActive ? l10n.active : l10n.inactive}',
                      ),
                    ),
                    // Un partido con marcador ya no se modifica.
                    if (!match.hasScore)
                      ActionsMenu([
                        (
                          Icons.sports_score,
                          l10n.closeMatch,
                          () => _open(CloseMatchPage(match: match)),
                        ),
                        (
                          Icons.edit,
                          l10n.edit,
                          () => _open(
                            MatchFormPage(
                              tournamentId: tournamentId,
                              match: match,
                            ),
                          ),
                        ),
                        (Icons.delete, l10n.delete, () => _delete(match)),
                      ]),
                  ],
                ),
                MatchScore(
                  match: match,
                  goalsLocal: match.goalsLocal,
                  goalsVisitor: match.goalsVisitor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
