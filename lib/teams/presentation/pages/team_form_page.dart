import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/countries.providers.dart';
import '../../../app/composition/teams.providers.dart';
import '../../../countries/presentation/widgets/country_dropdown.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/image_picker_field.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';
import '../../domain/entities/team.entity.dart';
import '../../domain/entities/team_input.entity.dart';

class TeamFormPage extends ConsumerStatefulWidget {
  const TeamFormPage({super.key, this.team});

  final Team? team;

  @override
  ConsumerState<TeamFormPage> createState() => _TeamFormPageState();
}

class _TeamFormPageState extends ConsumerState<TeamFormPage> {
  late final _name = TextEditingController(text: widget.team?.name);
  late int _countryId = widget.team?.countryId ?? 0;
  late bool _square = widget.team?.isImageSquare ?? false;
  String? _image;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await ref
        .read(teamsProvider)
        .save
        .execute(
          TeamInput(
            id: widget.team?.id,
            name: _name.text,
            countryId: _countryId,
            isImageSquare: _square,
            imageBase64: _image,
          ),
        );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AsyncLoader(
      load: () => ref.read(countriesProvider).getCombo.execute(),
      builder: (context, countries) => FormPage(
        title: l10n.team,
        onSubmit: _save,
        children: [
          TextFormField(
            controller: _name,
            maxLength: 100,
            decoration: InputDecoration(labelText: l10n.name),
            validator: requiredValidator(context),
          ),
          CountryDropdown(
            countries: countries,
            value: _countryId,
            onChanged: (country) => _countryId = country.id,
          ),
          SwitchListTile(
            title: Text(l10n.squareImage),
            value: _square,
            onChanged: (value) => setState(() => _square = value),
          ),
          ImagePickerField(
            label: l10n.image,
            currentUrl: widget.team?.image,
            onPicked: (value) => _image = value,
          ),
        ],
      ),
    );
  }
}
