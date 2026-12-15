import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/tournaments.providers.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/image_picker_field.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';
import '../../domain/entities/tournament.entity.dart';
import '../../domain/entities/tournament_input.entity.dart';

class TournamentFormPage extends ConsumerStatefulWidget {
  const TournamentFormPage({super.key, this.tournament});

  final Tournament? tournament;

  @override
  ConsumerState<TournamentFormPage> createState() => _TournamentFormPageState();
}

class _TournamentFormPageState extends ConsumerState<TournamentFormPage> {
  late final _name = TextEditingController(text: widget.tournament?.name);
  late final _remarks = TextEditingController(text: widget.tournament?.remarks);
  late bool _active = widget.tournament?.isActive ?? true;
  String? _image;

  @override
  void dispose() {
    _name.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await ref
        .read(tournamentsProvider)
        .save
        .execute(
          TournamentInput(
            id: widget.tournament?.id,
            name: _name.text,
            isActive: _active,
            remarks: _remarks.text,
            imageBase64: _image,
          ),
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormPage(
      title: l10n.tournament,
      onSubmit: _save,
      children: [
        TextFormField(
          controller: _name,
          maxLength: 100,
          decoration: InputDecoration(labelText: l10n.name),
          validator: requiredValidator(context),
        ),
        TextFormField(
          controller: _remarks,
          maxLines: 4,
          decoration: InputDecoration(labelText: l10n.remarks),
        ),
        SwitchListTile(
          title: Text(l10n.active),
          value: _active,
          onChanged: (value) => setState(() => _active = value),
        ),
        ImagePickerField(
          label: l10n.image,
          currentUrl: widget.tournament?.image,
          onPicked: (value) => _image = value,
        ),
      ],
    );
  }
}
