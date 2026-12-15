import 'package:flutter_fantasy/groups/infrastructure/repositories/http_group_member_repository.dart';
import 'package:flutter_fantasy/matches/domain/entities/match_input.entity.dart';
import 'package:flutter_fantasy/matches/infrastructure/repositories/http_match_repository.dart';
import 'package:flutter_fantasy/predictions/infrastructure/repositories/http_prediction_repository.dart';
import 'package:flutter_fantasy/shared/domain/errors/domain_errors.dart';
import 'package:flutter_fantasy/shared/domain/value_objects/page_request.dart';
import 'package:flutter_fantasy/shared/domain/value_objects/validation_rules.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_http.dart';

void main() {
  test('pide la página y el total con los parámetros del API', () async {
    final adapter = FakeAdapter(
      (request) => request.path.endsWith('totalRecordsBalance')
          ? (200, 25)
          : (200, <Object>[]),
    );
    final repository = HttpPredictionRepository(dio: fakeDio(adapter));

    final page = await repository.getBalance(
      const PageRequest(id: 3, page: 2, email: 'a+b@x.com', filter: ' col '),
    );

    expect(page.total, 25);
    final uri = adapter.requests.first.uri;
    expect(uri.path, '/api/predictions/paginatedBalance');
    expect(uri.queryParameters, {
      'id': '3',
      'page': '2',
      'recordsnumber': '20',
      'email': 'a+b@x.com',
      'filter': 'col',
    });
  });

  test('las fechas se envían y se leen en UTC', () async {
    final adapter = FakeAdapter(
      (request) => request.method == 'POST'
          ? (200, {})
          : request.path.endsWith('paginated')
          ? (
              200,
              [
                {
                  'id': 1,
                  'tournamentId': 1,
                  'date': '2027-01-10T15:00:00',
                  'localId': 1,
                  'visitorId': 2,
                },
              ],
            )
          : (200, 1),
    );
    final repository = HttpMatchRepository(dio: fakeDio(adapter));

    final page = await repository.getPage(const PageRequest(id: 1));
    await repository.save(
      MatchInput(
        tournamentId: 1,
        date: page.items.single.date,
        localId: 1,
        visitorId: 2,
        isActive: true,
      ),
    );

    expect(page.items.single.date, DateTime.utc(2027, 1, 10, 15));
    final sent = adapter.requests.last.data as Map;
    expect(sent['date'], '2027-01-10T15:00:00.000Z');
  });

  test('un miembro inexistente (404) es null', () async {
    final repository = HttpGroupMemberRepository(
      dio: fakeDio(FakeAdapter((_) => (404, 'ERR001'))),
    );

    expect(await repository.findByEmail(1, 'a@x.com'), isNull);
  });

  test('traduce códigos y estados a errores de dominio', () async {
    Future<DomainError> errorFor(int status, Object? body) async {
      final repository = HttpGroupMemberRepository(
        dio: fakeDio(FakeAdapter((_) => (status, body))),
      );
      try {
        await repository.join('ABC123');
      } on DomainError catch (error) {
        return error;
      }
      fail('debía fallar');
    }

    expect((await errorFor(400, 'ERR017')).message, 'ERR017');
    expect(await errorFor(400, 'ERR003'), isA<ConflictError>());
    expect(
      (await errorFor(400, {'code': 'X', 'description': 'Duplicado'})).message,
      'Duplicado',
    );
    expect(await errorFor(403, ''), isA<ForbiddenError>());
    expect(await errorFor(500, 'boom'), isA<UnexpectedError>());
  });

  test('la política de contraseña replica la del backend', () {
    expect(isValidPassword('Abcdef1!'), isTrue);
    expect(isValidPassword('abcdef1!'), isFalse);
    expect(isValidPassword('Abcdefg1'), isFalse);
    expect(isValidPassword('Ab1!'), isFalse);
  });
}
