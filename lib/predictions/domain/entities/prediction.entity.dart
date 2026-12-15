import '../../../matches/domain/entities/match.entity.dart';

final class Prediction {
  const Prediction({
    required this.id,
    required this.tournamentId,
    required this.groupId,
    required this.matchId,
    required this.userId,
    required this.match,
    this.goalsLocal,
    this.goalsVisitor,
    this.points,
    this.userName = '',
    this.userPhoto,
  });

  final int id;
  final int tournamentId;
  final int groupId;
  final int matchId;
  final String userId;
  final Match match;
  final int? goalsLocal;
  final int? goalsVisitor;
  final int? points;
  final String userName;
  final String? userPhoto;

  Prediction copyWith({int? goalsLocal, int? goalsVisitor}) => Prediction(
    id: id,
    tournamentId: tournamentId,
    groupId: groupId,
    matchId: matchId,
    userId: userId,
    match: match,
    goalsLocal: goalsLocal ?? this.goalsLocal,
    goalsVisitor: goalsVisitor ?? this.goalsVisitor,
    points: points,
    userName: userName,
    userPhoto: userPhoto,
  );
}
