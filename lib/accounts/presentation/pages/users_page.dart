import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/accounts.providers.dart';
import '../../../app/presentation/app_scaffold.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';

class UsersPage extends ConsumerWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      title: context.l10n.users,
      body: PagedListView(
        load: (page, filter) => ref
            .read(accountsProvider)
            .getUsers
            .execute(PageRequest(page: page, filter: filter)),
        itemBuilder: (context, user) => ListTile(
          leading: RemoteImage(user.photo, icon: Icons.person, circle: true),
          title: Text(user.fullName),
          subtitle: Text('${user.email}\n${user.countryName}'),
          isThreeLine: true,
          trailing: user.isAdmin ? Chip(label: Text(context.l10n.admin)) : null,
        ),
      ),
    );
  }
}
