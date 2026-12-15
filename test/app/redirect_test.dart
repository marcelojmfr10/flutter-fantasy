import 'package:flutter_fantasy/accounts/domain/entities/session.entity.dart';
import 'package:flutter_fantasy/app/presentation/redirect.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const user = Session(
    email: 'a@x.com',
    firstName: 'A',
    lastName: 'B',
    isAdmin: false,
  );

  test('sin sesión solo entra a inicio y autenticación', () {
    expect(redirectFor(null, '/'), isNull);
    expect(redirectFor(null, '/login/register'), isNull);
    expect(redirectFor(null, '/groups'), '/login');
    expect(redirectFor(null, '/profile'), '/login');
  });

  test('un usuario normal no entra a administración', () {
    expect(redirectFor(user, '/admin/teams'), '/');
    expect(redirectFor(user, '/groups'), isNull);
    expect(redirectFor(user, '/login'), '/groups');
  });
}
