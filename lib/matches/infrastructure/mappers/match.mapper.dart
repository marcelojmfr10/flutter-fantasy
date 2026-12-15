import '../../../shared/infrastructure/http/http_support.dart';
import '../../../teams/infrastructure/mappers/team.mapper.dart';
import '../../domain/entities/match.entity.dart';

Match matchFromJson(Json json) {
  final local = json['local'] as Json?;
  final visitor = json['visitor'] as Json?;
  return Match(
    id: json['id'] as int,
    tournamentId: json['tournamentId'] as int,
    date: parseUtc(json['date'] as String),
    localId: json['localId'] as int,
    visitorId: json['visitorId'] as int,
    local: local == null ? null : teamFromJson(local),
    visitor: visitor == null ? null : teamFromJson(visitor),
    goalsLocal: json['goalsLocal'] as int?,
    goalsVisitor: json['goalsVisitor'] as int?,
    isActive: json['isActive'] as bool? ?? false,
    isClosed: json['isClosed'] as bool? ?? false,
  );
}
