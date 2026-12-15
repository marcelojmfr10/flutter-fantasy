import 'package:dio/dio.dart';

import '../../../shared/domain/errors/domain_errors.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/group_member.entity.dart';
import '../../domain/repositories/group_member.repository.dart';

final class HttpGroupMemberRepository implements GroupMemberRepository {
  HttpGroupMemberRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/userGroups';

  @override
  Future<PagedResult<GroupMember>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<GroupMember?> findByEmail(int groupId, String email) async {
    try {
      return await fetchOne(
        dio,
        '$_path/$groupId/${Uri.encodeComponent(email)}',
        _toEntity,
      );
    } on NotFoundError {
      return null;
    }
  }

  @override
  Future<void> join(String code) =>
      guard(() => dio.post<Object>('$_path/join', data: {'code': code}));

  @override
  Future<void> setActive(GroupMember member, {required bool isActive}) => guard(
    () => dio.put<Object>(
      '$_path/full',
      data: {
        'id': member.id,
        'userId': member.userId,
        'groupId': member.groupId,
        'isActive': isActive,
      },
    ),
  );

  static GroupMember _toEntity(Json json) {
    final user = json['user'] as Json?;
    return GroupMember(
      id: json['id'] as int,
      userId: json['userId'] as String,
      groupId: json['groupId'] as int,
      isActive: json['isActive'] as bool? ?? false,
      name: user?['fullName'] as String? ?? '',
      email: user?['email'] as String? ?? '',
      phoneNumber: user?['phoneNumber'] as String? ?? '',
      photo: user?['photo'] as String?,
    );
  }
}
