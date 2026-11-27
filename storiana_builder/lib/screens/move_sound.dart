import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';

/// Move [soundData] to a new [SoundCollection].
class MoveSound extends ConsumerWidget {
  /// Create an instance.
  const MoveSound({required this.database, required this.soundData, super.key});

  /// The database to use.
  final GameDatabase database;

  /// The sound to move.
  final SoundData soundData;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(soundCollectionsProvider(database));
    return Cancel(
      child: SimpleScaffold(
        title: 'Select Collection',
        body: AsyncValueBuilder(
          value: value,
          builder: (soundCollections) => ListView.builder(
            itemBuilder: (context, index) {
              final collection = soundCollections[index];
              return ListTile(
                autofocus: index == 0,
                selected: collection.id == soundData.collectionId,
                title: Text(collection.name),
                onTap: () async {
                  context.pop();
                  await database.managers.soundDatas
                      .filter((f) => f.id.equals(soundData.id))
                      .update((o) => o(collectionId: Value(collection.id)));
                  for (final c in [
                    await ref.read(
                      soundCollectionProvider((
                        database: database,
                        id: soundData.collectionId,
                      )).future,
                    ),
                    collection,
                  ]) {
                    ref.invalidate(
                      soundsProvider((database: database, soundCollection: c)),
                    );
                  }
                },
              );
            },
            itemCount: soundCollections.length,
            shrinkWrap: true,
          ),
        ),
      ),
    );
  }
}
