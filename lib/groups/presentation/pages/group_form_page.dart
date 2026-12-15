import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/groups.providers.dart';
import '../../../app/composition/tournaments.providers.dart';
import '../../../shared/presentation/async_loader.dart';
import '../../../shared/presentation/form_page.dart';
import '../../../shared/presentation/image_picker_field.dart';
import '../../../shared/presentation/l10n.dart';
import '../../../shared/presentation/validators.dart';
import '../../../tournaments/domain/entities/tournament.entity.dart';
import '../../domain/entities/group.entity.dart';
import '../../domain/entities/group_input.entity.dart';

class GroupFormPage extends ConsumerStatefulWidget {
  const GroupFormPage({super.key, this.group});

  final Group? group;

  @override
  ConsumerState<GroupFormPage> createState() => _GroupFormPageState();
}

class _GroupFormPageState extends ConsumerState<GroupFormPage> {
  late final _name = TextEditingController(text: widget.group?.name);
  late final _remarks = TextEditingController(text: widget.group?.remarks);
  late bool _active = widget.group?.isActive ?? true;
  late int? _tournamentId = widget.group?.tournamentId;
  String? _image;

  @override
  void dispose() {
    _name.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final input = GroupInput(
      id: widget.group?.id,
      name: _name.text,
      tournamentId: _tournamentId ?? 0,
      isActive: _active,
      remarks: _remarks.text,
      imageBase64: _image,
    );
    final groups = ref.read(groupsProvider);
    if (widget.group == null) {
      final created = await groups.create.execute(input);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          content: SelectableText(
            context.l10n.groupCreated(created.name, created.code),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).okButtonLabel),
            ),
          ],
        ),
      );
    } else {
      await groups.update.execute(input);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // El torneo solo se elige al crear.
    return AsyncLoader(
      load: () => widget.group == null
          ? ref.read(tournamentsProvider).getCombo.execute()
          : Future.value(const <Tournament>[]),
      builder: (context, tournaments) => FormPage(
        title: widget.group == null ? l10n.newGroup : l10n.editGroup,
        onSubmit: _save,
        children: [
          TextFormField(
            controller: _name,
            maxLength: 100,
            decoration: InputDecoration(labelText: l10n.name),
            validator: requiredValidator(context),
          ),
          if (widget.group == null)
            DropdownButtonFormField<int>(
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.tournament),
              items: [
                for (final tournament in tournaments)
                  DropdownMenuItem(
                    value: tournament.id,
                    child: Text(tournament.name),
                  ),
              ],
              onChanged: (id) => _tournamentId = id,
              validator: (id) => id == null ? l10n.required : null,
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
            currentUrl: widget.group?.image,
            onPicked: (value) => _image = value,
          ),
        ],
      ),
    );
  }
}
