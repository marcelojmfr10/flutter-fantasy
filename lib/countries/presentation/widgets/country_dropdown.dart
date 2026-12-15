import 'package:flutter/material.dart';

import '../../../shared/presentation/l10n.dart';
import '../../domain/entities/country.entity.dart';

class CountryDropdown extends StatelessWidget {
  const CountryDropdown({
    super.key,
    required this.countries,
    required this.onChanged,
    this.value,
  });

  final List<Country> countries;
  final int? value;
  final ValueChanged<Country> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: countries.any((c) => c.id == value) ? value : null,
      isExpanded: true,
      decoration: InputDecoration(labelText: context.l10n.country),
      items: [
        for (final country in countries)
          DropdownMenuItem(value: country.id, child: Text(country.name)),
      ],
      onChanged: (id) => onChanged(countries.firstWhere((c) => c.id == id)),
      validator: (id) => id == null ? context.l10n.required : null,
    );
  }
}
