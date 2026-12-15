import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../groups/application/use_cases/check_member_active.use_case.dart';
import '../../groups/application/use_cases/create_group.use_case.dart';
import '../../groups/application/use_cases/ensure_predictions.use_case.dart';
import '../../groups/application/use_cases/get_group.use_case.dart';
import '../../groups/application/use_cases/get_groups.use_case.dart';
import '../../groups/application/use_cases/get_members.use_case.dart';
import '../../groups/application/use_cases/join_group.use_case.dart';
import '../../groups/application/use_cases/set_member_active.use_case.dart';
import '../../groups/application/use_cases/update_group.use_case.dart';
import '../../groups/domain/repositories/group.repository.dart';
import '../../groups/domain/repositories/group_member.repository.dart';
import '../../groups/infrastructure/repositories/http_group_member_repository.dart';
import '../../groups/infrastructure/repositories/http_group_repository.dart';
import 'core.providers.dart';

final groupRepositoryProvider = Provider<GroupRepository>(
  (ref) => HttpGroupRepository(dio: ref.watch(dioProvider)),
);

final groupMemberRepositoryProvider = Provider<GroupMemberRepository>(
  (ref) => HttpGroupMemberRepository(dio: ref.watch(dioProvider)),
);

final groupsProvider = Provider((ref) {
  final repository = ref.watch(groupRepositoryProvider);
  final members = ref.watch(groupMemberRepositoryProvider);
  return (
    getPage: GetGroupsUseCase(repository: repository),
    getById: GetGroupUseCase(repository: repository),
    create: CreateGroupUseCase(repository: repository),
    update: UpdateGroupUseCase(repository: repository),
    ensurePredictions: EnsurePredictionsUseCase(repository: repository),
    join: JoinGroupUseCase(repository: members),
    getMembers: GetMembersUseCase(repository: members),
    checkMemberActive: CheckMemberActiveUseCase(repository: members),
    setMemberActive: SetMemberActiveUseCase(repository: members),
  );
});
