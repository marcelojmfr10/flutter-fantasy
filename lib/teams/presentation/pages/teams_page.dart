import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/teams.providers.dart';
import '../../../app/presentation/app_scaffold.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/actions_menu.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/team.entity.dart';
import 'team_form_page.dart';

class TeamsPage extends ConsumerStatefulWidget {
  const TeamsPage({super.key});

  @override
  ConsumerState<TeamsPage> createState() => _TeamsPageState();
}

class _TeamsPageState extends ConsumerState<TeamsPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _edit([Team? team]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => TeamFormPage(team: team)),
    );
    if (saved ?? false) _list.reload();
  }

  Future<void> _delete(Team team) async {
    if (!await confirm(context, context.l10n.confirmDelete(team.name))) return;
    try {
      await ref.read(teamsProvider).delete.execute(team.id);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.teams,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.create,
        onPressed: _edit,
        child: const Icon(Icons.add),
      ),
      body: PagedListView<Team>(
        controller: _list,
        load: (page, filter) => ref
            .read(teamsProvider)
            .getPage
            .execute(PageRequest(page: page, filter: filter)),
        itemBuilder: (context, team) => ListTile(
          leading: RemoteImage(team.image, icon: Icons.shield_outlined),
          title: Text(team.name),
          subtitle: Text(team.countryName),
          trailing: ActionsMenu([
            (Icons.edit, l10n.edit, () => _edit(team)),
            (Icons.delete, l10n.delete, () => _delete(team)),
          ]),
        ),
      ),
    );
  }
}
