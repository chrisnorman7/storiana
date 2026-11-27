import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/shortcuts.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/performable_actions/rename_action.dart';
import 'package:storiana_builder/screens/edit_starting_point.dart';

/// The starting points tab.
class StartingPointsTab extends ConsumerWidget {
  /// Create an instance.
  const StartingPointsTab({required this.database, super.key});

  /// The database to use.
  final GameDatabase database;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = startingPointsProvider(database);
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (startingPoints) {
        if (startingPoints.isEmpty) {
          return const AlertText(
            text:
                'There are no starting points in this game. That is a problem!',
          );
        }
        return ListView.builder(
          itemBuilder: (context, index) {
            final startingPoint = startingPoints[index];
            final query = database.managers.startingPoints.filter(
              (f) => f.id.equals(startingPoint.id),
            );
            return PerformableActionsListTile(
              actions: [
                RenameAction(
                  context: context,
                  currentName: startingPoint.name,
                  setName: (newName) async {
                    await query.update((o) => o(name: Value(newName)));
                    ref.invalidate(provider);
                  },
                ),
                PerformableAction(
                  name: startingPoint.forPlayers
                      ? 'Make Private'
                      : 'Make Public',
                  activator: CrossPlatformSingleActivator(
                    LogicalKeyboardKey.keyP,
                    shift: true,
                  ),
                  checked: startingPoint.forPlayers,
                  invoke: () async {
                    await query.update(
                      (o) => o(forPlayers: Value(!startingPoint.forPlayers)),
                    );
                    ref.invalidate(provider);
                  },
                ),
                DeleteAction(() async {
                  if (startingPoints.length == 1) {
                    return context.showMessage(
                      message: 'Games require at least 1 starting point.',
                    );
                  }
                  await query.delete();
                  ref.invalidate(provider);
                }),
              ],
              autofocus: index == 0,
              title: Text(startingPoint.name),
              subtitle: Text(
                startingPoint.forPlayers ? 'Public' : 'For Testing',
              ),
              onTap: () => context.pushWidgetBuilder(
                (_) => EditStartingPoint(
                  database: database,
                  startingPointId: startingPoint.id,
                ),
              ),
            );
          },
          itemCount: startingPoints.length,
          shrinkWrap: true,
        );
      },
    );
  }
}
