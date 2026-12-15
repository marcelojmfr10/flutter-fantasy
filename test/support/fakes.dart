import 'package:flutter_fantasy/matches/domain/entities/match.entity.dart';
import 'package:flutter_fantasy/predictions/domain/entities/position.entity.dart';
import 'package:flutter_fantasy/predictions/domain/entities/prediction.entity.dart';
import 'package:flutter_fantasy/predictions/domain/repositories/prediction.repository.dart';
import 'package:flutter_fantasy/shared/domain/services/session.storage.dart';
import 'package:flutter_fantasy/shared/domain/services/system.clock.dart';
import 'package:flutter_fantasy/shared/domain/value_objects/page_request.dart';
import 'package:flutter_fantasy/shared/domain/value_objects/paged_result.dart';
import 'package:flutter_fantasy/teams/domain/entities/team.entity.dart';

class FixedClock implements Clock {
  FixedClock(this.now);
  DateTime now;

  @override
  DateTime nowUtc() => now;
}

class InMemorySessionStorage implements SessionStorage {
  InMemorySessionStorage([this.token]);
  String? token;

  @override
  Future<String?> read() async => token;
  @override
  Future<void> write(String value) async => token = value;
  @override
  Future<void> delete() async => token = null;
}

const longTeam = Team(
  id: 1,
  name: 'Bosnia y Herzegovina Selección Absoluta',
  countryId: 1,
);

Match buildMatch({required DateTime date, int? goalsLocal}) => Match(
  id: 1,
  tournamentId: 1,
  date: date,
  localId: 1,
  visitorId: 1,
  local: longTeam,
  visitor: longTeam,
  goalsLocal: goalsLocal,
);

Prediction buildPrediction(Match match) => Prediction(
  id: 7,
  tournamentId: 1,
  groupId: 2,
  matchId: match.id,
  userId: 'u1',
  match: match,
  userName: 'Nombre Muy Largo De Usuario Para Probar',
);

class InMemoryPredictionRepository implements PredictionRepository {
  InMemoryPredictionRepository([this.items = const []]);

  final List<Prediction> items;
  Prediction? saved;

  PagedResult<Prediction> get _page =>
      PagedResult(items: items, total: items.length);

  @override
  Future<PagedResult<Prediction>> getPage(PageRequest request) async => _page;
  @override
  Future<Prediction> getById(int id) async => items.first;
  @override
  Future<void> update(Prediction prediction) async => saved = prediction;
  @override
  Future<PagedResult<Prediction>> getByMatch(PageRequest request) async =>
      _page;
  @override
  Future<PagedResult<Prediction>> getBalance(PageRequest request) async =>
      _page;
  @override
  Future<PagedResult<Position>> getPositions(PageRequest request) async =>
      const PagedResult(items: [], total: 0);
}
