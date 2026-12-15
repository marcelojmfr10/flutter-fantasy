import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../accounts/presentation/pages/change_password_page.dart';
import '../../accounts/presentation/pages/email_request_page.dart';
import '../../accounts/presentation/pages/login_page.dart';
import '../../accounts/presentation/pages/profile_page.dart';
import '../../accounts/presentation/pages/register_page.dart';
import '../../accounts/presentation/pages/users_page.dart';
import '../../accounts/presentation/providers/session.provider.dart';
import '../../countries/presentation/pages/countries_page.dart';
import '../../groups/presentation/pages/group_detail_page.dart';
import '../../groups/presentation/pages/groups_page.dart';
import '../../teams/presentation/pages/teams_page.dart';
import '../../tournaments/presentation/pages/tournaments_page.dart';
import 'home_page.dart';
import 'redirect.dart';

// Siempre se navega con `go` (rutas anidadas): así el guard ve la ruta real.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) =>
        redirectFor(ref.read(sessionProvider).value, state.matchedLocation),
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const HomePage(),
        routes: [
          GoRoute(
            path: 'login',
            builder: (_, _) => const LoginPage(),
            routes: [
              GoRoute(
                path: 'register',
                builder: (_, _) => const RegisterPage(),
              ),
              GoRoute(
                path: 'recover-password',
                builder: (_, _) =>
                    const EmailRequestPage(EmailRequest.recoverPassword),
              ),
              GoRoute(
                path: 'resend-confirmation',
                builder: (_, _) =>
                    const EmailRequestPage(EmailRequest.resendConfirmation),
              ),
            ],
          ),
          GoRoute(
            path: 'profile',
            builder: (_, _) => const ProfilePage(),
            routes: [
              GoRoute(
                path: 'password',
                builder: (_, _) => const ChangePasswordPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/groups',
        builder: (_, _) => const GroupsPage(),
        routes: [
          GoRoute(
            path: ':id',
            redirect: (_, state) =>
                int.tryParse(state.pathParameters['id']!) == null
                ? '/groups'
                : null,
            builder: (_, state) => GroupDetailPage(
              groupId: int.parse(state.pathParameters['id']!),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/admin/countries',
        builder: (_, _) => const CountriesPage(),
      ),
      GoRoute(path: '/admin/teams', builder: (_, _) => const TeamsPage()),
      GoRoute(
        path: '/admin/tournaments',
        builder: (_, _) => const TournamentsPage(),
      ),
      GoRoute(path: '/admin/users', builder: (_, _) => const UsersPage()),
    ],
  );
});
