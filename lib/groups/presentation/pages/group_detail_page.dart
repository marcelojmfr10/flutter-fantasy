import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/groups.providers.dart';
import '../../../predictions/presentation/widgets/positions_tab.dart';
import '../../../predictions/presentation/widgets/predictions_tab.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/remote_image.dart';

class GroupDetailPage extends ConsumerWidget {
  const GroupDetailPage({super.key, required this.groupId});

  final int groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncLoader(
      load: () async {
        final groups = ref.read(groupsProvider);
        await groups.ensurePredictions.execute(groupId);
        return groups.getById.execute(groupId);
      },
      builder: (context, group) => DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(group.name),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: RemoteImage(
                  group.tournamentImage,
                  size: 40,
                  icon: Icons.emoji_events,
                ),
              ),
            ],
            bottom: TabBar(
              tabs: [
                Tab(text: context.l10n.predictions),
                Tab(text: context.l10n.positions),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              PredictionsTab(groupId: groupId),
              PositionsTab(groupId: groupId),
            ],
          ),
        ),
      ),
    );
  }
}
