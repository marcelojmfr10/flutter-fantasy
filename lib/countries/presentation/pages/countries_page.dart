import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/countries.providers.dart';
import '../../../app/presentation/app_scaffold.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/presentation/actions_menu.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/paged_list_view.dart';
import '../../../shared/presentation/validators.dart';
import '../../domain/entities/country.entity.dart';

class CountriesPage extends ConsumerStatefulWidget {
  const CountriesPage({super.key});

  @override
  ConsumerState<CountriesPage> createState() => _CountriesPageState();
}

class _CountriesPageState extends ConsumerState<CountriesPage> {
  final _list = PagedListController();

  @override
  void dispose() {
    _list.dispose();
    super.dispose();
  }

  Future<void> _edit([Country? country]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => _CountryForm(country)),
    );
    if (saved ?? false) _list.reload();
  }

  Future<void> _delete(Country country) async {
    if (!await confirm(context, context.l10n.confirmDelete(country.name))) {
      return;
    }
    try {
      await ref.read(countriesProvider).delete.execute(country.id);
      _list.reload();
    } catch (error) {
      if (mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.countries,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.create,
        onPressed: _edit,
        child: const Icon(Icons.add),
      ),
      body: PagedListView<Country>(
        controller: _list,
        load: (page, filter) => ref
            .read(countriesProvider)
            .getPage
            .execute(PageRequest(page: page, filter: filter)),
        itemBuilder: (context, country) => ListTile(
          title: Text(country.name),
          subtitle: Text(l10n.teamsCount(country.teamsCount)),
          trailing: ActionsMenu([
            (Icons.edit, l10n.edit, () => _edit(country)),
            (Icons.delete, l10n.delete, () => _delete(country)),
          ]),
        ),
      ),
    );
  }
}

class _CountryForm extends ConsumerStatefulWidget {
  const _CountryForm(this.country);

  final Country? country;

  @override
  ConsumerState<_CountryForm> createState() => _CountryFormState();
}

class _CountryFormState extends ConsumerState<_CountryForm> {
  late final _name = TextEditingController(text: widget.country?.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.country,
      onSubmit: () async {
        await ref
            .read(countriesProvider)
            .save
            .execute(id: widget.country?.id, name: _name.text);
        if (context.mounted) Navigator.pop(context, true);
      },
      children: [
        TextFormField(
          controller: _name,
          maxLength: 100,
          decoration: InputDecoration(labelText: l10n.name),
          validator: requiredValidator(context),
        ),
      ],
    );
  }
}
