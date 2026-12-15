final class GroupMember {
  const GroupMember({
    required this.id,
    required this.userId,
    required this.groupId,
    required this.isActive,
    this.name = '',
    this.email = '',
    this.phoneNumber = '',
    this.photo,
  });

  final int id;
  final String userId;
  final int groupId;
  final bool isActive;
  final String name;
  final String email;
  final String phoneNumber;
  final String? photo;
}
