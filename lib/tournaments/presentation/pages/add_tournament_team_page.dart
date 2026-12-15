import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/countries.providers.dart';
import '../../../app/composition/teams.providers.dart';
import '../../../app/composition/tournaments.providers.dart';
import '../../../countries/presentation/widgets/country_dropdown.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../teams/domain/entities/team.entity.dart';

/// Primero el país y luego uno de sus equipos.
class AddTournamentTeamPage extends ConsumerStatefulWidget {
  const AddTournamentTeamPage({super.key, required this.tournamentId});

  final int tournamentId;

  @override
  ConsumerState<AddTournamentTeamPage> createState() =>
      _AddTournamentTeamPageState();
}

class _AddTournamentTeamPageState extends ConsumerState<AddTournamentTeamPage> {
  int? _countryId;
  int? _teamId;
  List<Team> _teams = const [];

  Future<void> _selectCountry(int countryId) async {
    setState(() {
      _countryId = countryId;
      _teamId = null;
      _teams = const [];
    });
    try {
      final teams = await ref.read(teamsProvider).getCombo.execute(countryId);
      // Ignora la respuesta si ya se eligió otro país.
      if (mounted && _countryId == countryId) setState(() => _teams = teams);
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AsyncLoader(
      load: () => ref.read(countriesProvider).getCombo.execute(),
      builder: (context, countries) => FormPage(
        title: l10n.addTeam,
        onSubmit: () async {
          await ref
              .read(tournamentsProvider)
              .addTeam
              .execute(widget.tournamentId, _teamId!);
          if (context.mounted) Navigator.pop(context, true);
        },
        children: [
          CountryDropdown(
            countries: countries,
            value: _countryId,
            onChanged: (country) => _selectCountry(country.id),
          ),
          DropdownButtonFormField<int>(
            key: ValueKey(_countryId),
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.team),
            items: [
              for (final team in _teams)
                DropdownMenuItem(value: team.id, child: Text(team.name)),
            ],
            onChanged: (id) => _teamId = id,
            validator: (id) => id == null ? l10n.required : null,
          ),
        ],
      ),
    );
  }
}
