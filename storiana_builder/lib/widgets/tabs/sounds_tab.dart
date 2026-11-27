import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/performable_actions/rename_action.dart';
import 'package:storiana_builder/screens/edit_sounds.dart';

/// The sounds tab.
class SoundsTab extends ConsumerWidget {
  /// Create an instance.
  const SoundsTab({required this.database, super.key});

  /// The database to use.
  final GameDatabase database;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = soundCollectionsProvider(database);
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (soundCollections) {
        if (soundCollections.isEmpty) {
          return const AlertText(
            text: 'No sound collections have been created yet.',
          );
        }
        return ListView.builder(
          itemBuilder: (context, index) {
            final collection = soundCollections[index];
            final query = database.managers.soundCollections.filter(
              (f) => f.id.equals(collection.id),
            );
            return PerformableActionsListTile(
              actions: [
                RenameAction(
                  context: context,
                  currentName: collection.name,
                  setName: (newName) async {
                    await query.update((o) => o(name: Value(newName)));
                    ref.invalidate(provider);
                  },
                ),
                DeleteAction(() async {
                  final sounds = await ref.read(
                    soundsProvider((
                      database: database,
                      soundCollection: collection,
                    )).future,
                  );
                  if (sounds.isEmpty) {
                    await query.delete();
                    ref.invalidate(provider);
                  } else if (context.mounted) {
                    await context.showMessage(
                      message: 'You can only delete empty sound collections.',
                    );
                  }
                }),
              ],
              autofocus: index == 0,
              title: Text(collection.name),
              onTap: () => context.pushWidgetBuilder(
                (_) =>
                    EditSounds(database: database, soundCollection: collection),
              ),
            );
          },
          itemCount: soundCollections.length,
          shrinkWrap: true,
        );
      },
    );
  }
}
