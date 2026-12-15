import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
import '../../domain/entities/register_data.entity.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  Country? _country;
  String? _photo;

  @override
  void dispose() {
    for (final controller in [
      _firstName,
      _lastName,
      _phone,
      _email,
      _password,
      _confirm,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _register() async {
    await ref
        .read(accountsProvider)
        .register
        .execute(
          RegisterData(
            email: _email.text,
            firstName: _firstName.text,
            lastName: _lastName.text,
            phoneNumber: _phone.text,
            password: _password.text,
            passwordConfirm: _confirm.text,
            countryId: _country!.id,
            countryName: _country!.name,
            language: Localizations.localeOf(context).languageCode,
            photoBase64: _photo,
          ),
        );
    if (!mounted) return;
    showMessage(context, context.l10n.registered);
    Navigator.pop(context);
  }

  Widget _text(
    TextEditingController controller,
    String label, {
    TextInputType? keyboard,
    bool obscure = false,
    FormFieldValidator<String>? validator,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboard,
    obscureText: obscure,
    decoration: InputDecoration(labelText: label, errorMaxLines: 3),
    validator: validator ?? requiredValidator(context),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AsyncLoader(
      load: () => ref.read(countriesProvider).getCombo.execute(),
      builder: (context, countries) => FormPage(
        title: l10n.register,
        submitLabel: l10n.register,
        onSubmit: _register,
        children: [
          _text(_firstName, l10n.firstName),
          _text(_lastName, l10n.lastName),
          _text(_phone, l10n.phoneNumber, keyboard: TextInputType.phone),
          CountryDropdown(
            countries: countries,
            value: _country?.id,
            onChanged: (country) => _country = country,
          ),
          _text(
            _email,
            l10n.email,
            keyboard: TextInputType.emailAddress,
            validator: emailValidator(context),
          ),
          _text(
            _password,
            l10n.password,
            obscure: true,
            validator: newPasswordValidator(context),
          ),
          _text(
            _confirm,
            l10n.confirmPassword,
            obscure: true,
            validator: (value) =>
                value == _password.text ? null : l10n.passwordMismatch,
          ),
          ImagePickerField(
            label: l10n.photo,
            onPicked: (value) => _photo = value,
          ),
        ],
      ),
    );
  }
}
