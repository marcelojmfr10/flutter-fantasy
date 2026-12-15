import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../accounts/presentation/providers/session.provider.dart';
import '../../shared/presentation/l10n.dart';
import '../../shared/presentation/remote_image.dart';

/// Pantalla principal de una sección, con el menú lateral.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      drawer: const _AppDrawer(),
      floatingActionButton: floatingActionButton,
      body: SafeArea(child: body),
    );
  }
}

class _AppDrawer extends ConsumerWidget {
  const _AppDrawer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final session = ref.watch(sessionProvider).value;

    Widget item(IconData icon, String label, String path) => ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        context.go(path);
      },
    );

    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            if (session != null)
              ListTile(
                leading: RemoteImage(
                  session.photo,
                  icon: Icons.person,
                  circle: true,
                ),
                title: Text(session.fullName),
                subtitle: Text(session.email),
              )
            else
              ListTile(
                leading: const Icon(Icons.sports_soccer),
                title: Text(l10n.appTitle),
              ),
            const Divider(),
            item(Icons.home, l10n.home, '/'),
            if (session == null) ...[
              item(Icons.login, l10n.login, '/login'),
              item(Icons.person_add, l10n.register, '/login/register'),
            ] else ...[
              item(Icons.sports_soccer, l10n.myGroups, '/groups'),
              item(Icons.person, l10n.profile, '/profile'),
              if (session.isAdmin) ...[
                const Divider(),
                item(Icons.public, l10n.countries, '/admin/countries'),
                item(Icons.shield_outlined, l10n.teams, '/admin/teams'),
                item(
                  Icons.emoji_events,
                  l10n.tournaments,
                  '/admin/tournaments',
                ),
                item(Icons.people, l10n.users, '/admin/users'),
              ],
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: Text(l10n.logout),
                onTap: () {
                  Navigator.pop(context);
                  ref.read(sessionProvider.notifier).logout();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
