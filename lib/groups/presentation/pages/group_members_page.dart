import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/groups.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/group_member.entity.dart';

class GroupMembersPage extends ConsumerStatefulWidget {
  const GroupMembersPage({super.key, required this.groupId});

  final int groupId;

  @override
  ConsumerState<GroupMembersPage> createState() => _GroupMembersPageState();
}

class _GroupMembersPageState extends ConsumerState<GroupMembersPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _setActive(GroupMember member, bool isActive) async {
    try {
      await ref
          .read(groupsProvider)
          .setMemberActive
          .execute(member, isActive: isActive);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.members)),
      body: PagedListView<GroupMember>(
        controller: _list,
        load: (page, filter) => ref
            .read(groupsProvider)
            .getMembers
            .execute(
              PageRequest(id: widget.groupId, page: page, filter: filter),
            ),
        itemBuilder: (context, member) => SwitchListTile(
          secondary: RemoteImage(
            member.photo,
            icon: Icons.person,
            circle: true,
          ),
          title: Text(member.name),
          subtitle: Text(
            [
              member.email,
              member.phoneNumber,
            ].where((v) => v.isNotEmpty).join('\n'),
          ),
          value: member.isActive,
          onChanged: (value) => _setActive(member, value),
        ),
      ),
    );
  }
}
