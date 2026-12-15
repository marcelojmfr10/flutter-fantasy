import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../accounts/presentation/providers/session.provider.dart';
import '../../../app/composition/groups.providers.dart';
import '../../../app/presentation/app_scaffold.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/actions_menu.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/group.entity.dart';
import 'group_form_page.dart';
import 'group_members_page.dart';
import 'join_group_page.dart';

class GroupsPage extends ConsumerStatefulWidget {
  const GroupsPage({super.key});

  @override
  ConsumerState<GroupsPage> createState() => _GroupsPageState();
}

class _GroupsPageState extends ConsumerState<GroupsPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _list.reload();
  }

  Future<void> _copyCode(Group group) async {
    await Clipboard.setData(ClipboardData(text: group.code));
    if (mounted) showMessage(context, context.l10n.codeCopied(group.code));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final email = ref.watch(sessionProvider).value?.email ?? '';
    return AppScaffold(
      title: l10n.myGroups,
      actions: [
        IconButton(
          tooltip: l10n.joinGroup,
          onPressed: () => _open(const JoinGroupPage()),
          icon: const Icon(Icons.group_add),
        ),
      ],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _open(const GroupFormPage()),
        icon: const Icon(Icons.add),
        label: Text(l10n.newGroup),
      ),
      body: PagedListView<Group>(
        controller: _list,
        load: (page, filter) => ref
            .read(groupsProvider)
            .getPage
            .execute(PageRequest(page: page, filter: filter)),
        itemBuilder: (context, group) => Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ListTile(
            leading: RemoteImage(group.image, icon: Icons.groups),
            title: Text(group.name),
            subtitle: Text(
              '${group.tournamentName} · ${group.isActive ? l10n.active : l10n.inactive}\n'
              '${l10n.admin}: ${group.adminName} · '
              '${l10n.membersCount(group.membersCount)}',
            ),
            isThreeLine: true,
            onTap: group.isActive
                ? () {
                    context.go('/groups/${group.id}');
                  }
                : null,
            trailing: ActionsMenu([
              (Icons.copy, l10n.copyCode, () => _copyCode(group)),
              if (group.isManagedBy(email)) ...[
                (
                  Icons.edit,
                  l10n.edit,
                  () => _open(GroupFormPage(group: group)),
                ),
                if (group.isActive)
                  (
                    Icons.people,
                    l10n.members,
                    () => _open(GroupMembersPage(groupId: group.id)),
                  ),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}
