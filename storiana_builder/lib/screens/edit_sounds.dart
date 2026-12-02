import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/shortcuts.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:file_selector/file_selector.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/services.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/constants.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/performable_actions/rename_action.dart';
import 'package:storiana_builder/screens/move_sound.dart';
import 'package:storiana_builder/screens/record_screen.dart';
import 'package:storiana_builder/screens/replace_sound.dart';
import 'package:storiana_builder/shortcuts.dart';
import 'package:storiana_builder/src/sound_data_references.dart';

/// A screen for editing the sounds in a [soundCollection].
class EditSounds extends ConsumerWidget {
  /// Create an instance.
  const EditSounds({
    required this.database,
    required this.soundCollection,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The sound collection to show sounds for.
  final SoundCollection soundCollection;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = soundsProvider((
      database: database,
      soundCollection: soundCollection,
    ));
    final value = ref.watch(provider);
    return CallbackShortcuts(
      bindings: {
        newShortcut: () => _newSounds(ref),
        newRecordingShortcut: () => _pushRecordingScreen(ref),
        const SingleActivator(LogicalKeyboardKey.escape): context.pop,
      },
      child: SimpleScaffold(
        actions: [
          IconButton(
            onPressed: () => _pushRecordingScreen(ref),
            icon: const Icon(Icons.mic),
            tooltip:
                // ignore: lines_longer_than_80_chars
                'Record from microphone (${useControlKey ? "CTRL" : "CMD"}+SHIFT+N)',
          ),
        ],
        title: 'Sounds',
        body: AsyncValueBuilder(
          value: value,
          builder: (sounds) {
            if (sounds.isEmpty) {
              return const AlertText(text: 'This collection has no sounds.');
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final sound = sounds[index];
                final query = database.managers.soundDatas.filter(
                  (f) => f.id.equals(sound.id),
                );
                return PlaySoundSemantics(
                  sound: SoundFromDatabase.fromSoundData(
                    database: database,
                    soundData: sound,
                    destroy: false,
                    volume: defaultSoundVolume,
                  ),
                  child: PerformableActionsBuilder(
                    actions: [
                      RenameAction(
                        context: context,
                        currentName: sound.name,
                        setName: (newName) async {
                          await query.update((o) => o(name: Value(newName)));
                          ref.invalidate(provider);
                        },
                      ),
                      PerformableAction(
                        name: 'Replace Sound File',
                        activator: replaceSoundFileShortcut,
                        invoke: () => _replaceSoundFile(ref, sound),
                      ),
                      PerformableAction(
                        name: 'Replace Sound Recording',
                        activator: recordShortcut,
                        invoke: () => _replaceSoundRecording(ref, sound),
                      ),
                      PerformableAction(
                        name: 'Move Sound',
                        activator: moveShortcut,
                        invoke: () => context.pushWidgetBuilder(
                          (_) =>
                              MoveSound(database: database, soundData: sound),
                        ),
                      ),
                      DeleteAction(() async {
                        final references =
                            await SoundDataReferences.findReferences(
                              database: database,
                              soundData: sound,
                            );
                        if (references.hasReferences) {
                          final String error;
                          if (references.configuration != null) {
                            error =
                                'This sound is the main theme for the game.';
                          } else if (references.roomAmbiances.isNotEmpty) {
                            final roomNames = references.roomAmbiances
                                .map((room) => room.name)
                                .join(', ');
                            error =
                                // ignore: lines_longer_than_80_chars
                                'This sound is the ambiance for the following rooms: $roomNames.';
                          } else if (references.roomDescriptions.isNotEmpty) {
                            final roomNames = references.roomDescriptions
                                .map((room) => room.name)
                                .join(', ');
                            error =
                                // ignore: lines_longer_than_80_chars
                                'This sound is the the description for the following rooms: $roomNames.';
                          } else if (references.zones.isNotEmpty) {
                            final zoneNames = references.zones
                                .map((zone) => zone.name)
                                .join(', ');
                            error =
                                // ignore: lines_longer_than_80_chars
                                'This sound is the music for the following zones: $zoneNames.';
                          } else if (references.actions.isNotEmpty) {
                            final actionNames = references.actions
                                .map((action) => action.name)
                                .join(', ');
                            error =
                                // ignore: lines_longer_than_80_chars
                                'This sound is used by the following actions: $actionNames.';
                          } else if (references.startingPoints.isNotEmpty) {
                            final startingPointNames = references.startingPoints
                                .map((startingPoint) => startingPoint.name)
                                .join(', ');
                            error =
                                // ignore: lines_longer_than_80_chars
                                'This sound is the earcon for the following starting points: $startingPointNames.';
                          } else {
                            throw StateError(
                              // ignore: lines_longer_than_80_chars
                              'Sound $sounds has references, but the code does not find them.',
                            );
                          }
                          if (context.mounted) {
                            await context.showMessage(message: error);
                          }
                          return;
                        }
                        await query.delete();
                        ref.invalidate(provider);
                      }),
                    ],
                    builder: (builderContext, controller) => ListTile(
                      autofocus: index == 0,
                      title: Text(sound.name),
                      subtitle: Text(filesize(sound.data.length)),
                      onTap: controller.toggle,
                    ),
                  ),
                );
              },
              itemCount: sounds.length,
              shrinkWrap: true,
            );
          },
        ),
        floatingActionButton: NewButton(
          onPressed: () => _newSounds(ref),
          tooltip: 'New sound',
        ),
      ),
    );
  }

  /// Add new sound(s).
  Future<void> _newSounds(WidgetRef ref) async {
    final context = ref.context;
    final soundFiles = await openFiles(
      acceptedTypeGroups: [audioFileExtensionsGroup],
      confirmButtonText: 'Import',
    );
    final soundDatas = <String, List<int>>{};
    if (!SoLoud.instance.isInitialized) {
      await SoLoud.instance.init();
    }
    for (final file in soundFiles) {
      final filePath = file.path;
      final bytes = await file.readAsBytes();
      try {
        final source = await SoLoud.instance.loadMem(filePath, bytes);
        soundDatas[path.basenameWithoutExtension(filePath)] = bytes;
        await SoLoud.instance.disposeSource(source);
        // ignore: avoid_catches_without_on_clauses
      } catch (e) {
        if (context.mounted) {
          await context.showMessage(
            message: 'Error loading file ${file.path}: $e',
          );
        }
        return;
      }
    }
    await database.transaction(() async {
      for (final MapEntry(:key, :value) in soundDatas.entries) {
        final buffer = Uint8List.fromList(value);
        final query = database.managers.soundDatas.filter(
          (f) =>
              f.data.equals(buffer) &
              f.collectionId.id.equals(soundCollection.id),
        );
        final maybe = await query.getSingleOrNull();
        if (maybe == null) {
          await database.managers.soundDatas.create(
            (o) => o(collectionId: soundCollection.id, name: key, data: buffer),
          );
        } else {
          await query.update((o) => o(name: Value(key)));
        }
      }
    });
    ref.invalidate(
      soundsProvider((database: database, soundCollection: soundCollection)),
    );
  }

  /// Replace [soundData] with a new file.
  Future<void> _replaceSoundFile(WidgetRef ref, SoundData soundData) async {
    final context = ref.context;
    final soundFile = await openFile(
      acceptedTypeGroups: [audioFileExtensionsGroup],
      confirmButtonText: 'Replace',
    );
    if (soundFile == null) {
      return; // The user cancelled.
    }
    if (context.mounted) {
      await context.pushWidgetBuilder(
        (_) => ReplaceSound(
          database: database,
          soundData: soundData,
          file: soundFile,
        ),
      );
    }
  }

  /// Replace [soundData] with a recording.
  Future<void> _replaceSoundRecording(
    WidgetRef ref,
    SoundData soundData,
  ) async {
    final context = ref.context;
    await context.sourceLoader.disposeSound(
      SoundFromDatabase.fromSoundData(
        database: database,
        soundData: soundData,
        destroy: true,
      ),
    );
    if (context.mounted) {
      await context.pushWidgetBuilder(
        (_) => RecordScreen(
          database: database,
          onSoundRecorded: (value) async {
            await database.managers.soundDatas
                .filter((f) => f.id.equals(soundData.id))
                .update((o) => o(data: Value(value)));
            ref.invalidate(
              soundsProvider((
                database: database,
                soundCollection: soundCollection,
              )),
            );
          },
        ),
      );
    }
  }

  /// Push the recorder screen.
  Future<void> _pushRecordingScreen(WidgetRef ref) async {
    final sounds = await ref.read(
      soundsProvider((database: database, soundCollection: soundCollection))
          .future,
    );
    final n = sounds.length + 1;
    if (ref.context.mounted) {
      await ref.context.pushWidgetBuilder(
        (_) => RecordScreen(
          database: database,
          createSoundData: CreateSoundData(
            soundCollection: soundCollection,
            name: '${soundCollection.name} $n',
          ),
        ),
      );
    }
  }
}
