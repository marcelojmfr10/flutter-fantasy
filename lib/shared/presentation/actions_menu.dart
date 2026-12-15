import 'package:flutter/material.dart';

/// Menú de acciones de una fila; evita filas de botones que no caben en 360 dp.
class ActionsMenu extends StatelessWidget {
  const ActionsMenu(this.actions, {super.key});

  final List<(IconData icon, String label, VoidCallback onTap)> actions;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<VoidCallback>(
      onSelected: (action) => action(),
      itemBuilder: (context) => [
        for (final (icon, label, onTap) in actions)
          PopupMenuItem(
            value: onTap,
            child: Row(
              children: [
                Icon(icon),
                const SizedBox(width: 12),
                Flexible(child: Text(label)),
              ],
            ),
          ),
      ],
    );
  }
}
