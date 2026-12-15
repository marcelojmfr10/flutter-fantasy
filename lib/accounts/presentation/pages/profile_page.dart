import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/composition/accounts.providers.dart';
import '../../../app/composition/countries.providers.dart';
import '../../../countries/domain/entities/country.entity.dart';
import '../../../countries/presentation/widgets/country_dropdown.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/feedback.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/image_picker_field.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';
import '../../domain/entities/user.entity.dart';
import '../providers/session.provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncLoader(
      load: () async => (
        ref.read(accountsProvider).getProfile.execute(),
        ref.read(countriesProvider).getCombo.execute(),
      ).wait,
      builder: (context, data) =>
          _ProfileForm(user: data.$1, countries: data.$2),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({required this.user, required this.countries});

  final User user;
  final List<Country> countries;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final _firstName = TextEditingController(text: widget.user.firstName);
  late final _lastName = TextEditingController(text: widget.user.lastName);
  late final _phone = TextEditingController(text: widget.user.phoneNumber);
  late int _countryId = widget.user.countryId;
  late String _countryName = widget.user.countryName;
  String? _photo;

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final session = await ref
        .read(accountsProvider)
        .updateProfile
        .execute(
          widget.user.copyWith(
            firstName: _firstName.text,
            lastName: _lastName.text,
            phoneNumber: _phone.text,
            countryId: _countryId,
            countryName: _countryName,
          ),
          photoBase64: _photo,
        );
    ref.read(sessionProvider.notifier).replace(session);
    if (!mounted) return;
    showMessage(context, context.l10n.savedOk);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.profile,
      onSubmit: _save,
      footer: [
        TextButton(
          onPressed: () => context.go('/profile/password'),
          child: Text(l10n.changePassword),
        ),
      ],
      children: [
        Text(widget.user.email, textAlign: TextAlign.center),
        TextFormField(
          controller: _firstName,
          decoration: InputDecoration(labelText: l10n.firstName),
          validator: requiredValidator(context),
        ),
        TextFormField(
          controller: _lastName,
          decoration: InputDecoration(labelText: l10n.lastName),
          validator: requiredValidator(context),
        ),
        TextFormField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(labelText: l10n.phoneNumber),
        ),
        CountryDropdown(
          countries: widget.countries,
          value: _countryId,
          onChanged: (country) {
            _countryId = country.id;
            _countryName = country.name;
          },
        ),
        ImagePickerField(
          label: l10n.photo,
          currentUrl: widget.user.photo,
          onPicked: (value) => _photo = value,
        ),
      ],
    );
  }
}
