import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/predictions.providers.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/remote_image.dart';
import '../../domain/entities/position.entity.dart';
import '../pages/balance_page.dart';

class PositionsTab extends ConsumerWidget {
  const PositionsTab({super.key, required this.groupId});

  final int groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PagedListView<Position>(
      load: (page, filter) => ref
          .read(predictionsProvider)
          .getPositions
          .execute(PageRequest(id: groupId, page: page, filter: filter)),
      itemBuilder: (context, position) => ListTile(
        leading: RemoteImage(position.photo, icon: Icons.person, circle: true),
        title: Text(position.name),
        subtitle: Text(context.l10n.points('${position.points}')),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BalancePage(groupId: groupId, position: position),
          ),
        ),
      ),
    );
  }
}
