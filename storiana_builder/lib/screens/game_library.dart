import 'dart:io';

import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:recase/recase.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/constants.dart';
import 'package:storiana_builder/providers.dart';
import 'package:storiana_builder/widgets/game_file_list_tile.dart';

/// The game library screen.
class GameLibrary extends ConsumerWidget {
  /// Create an instance.
  const GameLibrary({super.key});

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(gameFilesProvider);
    return CommonShortcuts(
      newCallback: () => _newGame(ref),
      child: SimpleScaffold(
        title: 'Game Library',
        body: AsyncValueBuilder(
          value: value,
          builder: (files) {
            if (files.isEmpty) {
              return const AlertText(
                text: 'There are no games in your library.',
              );
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final file = files[index];
                return GameFileListTile(file: file, autofocus: index == 0);
              },
              itemCount: files.length,
              shrinkWrap: true,
            );
          },
        ),
        floatingActionButton: NewButton(
          onPressed: () => _newGame(ref),
          tooltip: 'New game',
        ),
      ),
    );
  }

  /// Create a new game.
  Future<void> _newGame(WidgetRef ref) async {
    final gamesDirectory = await ref.read(gamesDirectoryProvider.future);
    final files = await ref.read(gameFilesProvider.future);
    final existingFilenames = files.map((file) => path.basename(file.path));
    if (ref.context.mounted) {
      return ref.context.pushWidgetBuilder(
        (builderContext) => GetText(
          onDone: (name) async {
            builderContext.pop();
            final file = File(
              path.join(
                gamesDirectory.path,
                '$name$modifiableGameFileExtension',
              ),
            );
            final db = GameDatabase(NativeDatabase(file));
            final zone = await db.managers.zones.createReturning(
              (o) => o(name: 'The First Zone'),
            );
            final room = await db.managers.rooms.createReturning(
              (o) => o(name: 'The First Room', zoneId: zone.id),
            );
            await db.managers.gameConfigurations.create(
              (o) => o(name: name.sentenceCase),
            );
            await db.managers.startingPoints.create(
              (o) => o(
                name: 'Generic Player',
                roomId: room.id,
                forPlayers: const Value(true),
              ),
            );
            for (final name in ['Music', 'Room Descriptions', 'Doors']) {
              await db.managers.soundCollections.create((o) => o(name: name));
            }
            ref.invalidate(gameFilesProvider);
          },
          labelText: 'Filename',
          title: 'New Game',
          validator: (value) => FormBuilderValidators.compose<String>([
            FormBuilderValidators.required(errorText: 'Enter a filename.'),
            FormBuilderValidators.fileName(
              errorText: 'Enter a valid filename.',
            ),
            (value) {
              if (value != null &&
                  existingFilenames.contains(value.toLowerCase())) {
                return 'A file with this name already exists.';
              }
              return null;
            },
          ])(value),
        ),
      );
    }
  }
}
