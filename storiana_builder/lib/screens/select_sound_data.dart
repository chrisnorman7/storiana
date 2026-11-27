import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/services.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/constants.dart';
import 'package:storiana_builder/screens/record_screen.dart';
import 'package:storiana_builder/shortcuts.dart';

/// A screen for selecting a new sound data.
class SelectSoundData extends ConsumerStatefulWidget {
  /// Create an instance.
  const SelectSoundData({
    required this.database,
    required this.onChanged,
    required this.newRecordingName,
    this.soundDataId,
    this.looping = false,
    this.selectSoundCollectionTitle = 'Select Collection',
    this.selectSoundTitle = 'Select Sound',
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when the sound data changes.
  final ValueChanged<SoundData> onChanged;

  /// The name for any recorded sound.
  final String newRecordingName;

  /// The ID of the current sound data.
  final int? soundDataId;

  /// Whether the sound should loop.
  final bool looping;

  /// The title of the select sound collection screen.
  final String selectSoundCollectionTitle;

  /// The title of the select sound screen.
  final String selectSoundTitle;

  /// Create state for this widget.
  @override
  SelectSoundDataState createState() => SelectSoundDataState();
}

/// State for [SelectSoundData].
class SelectSoundDataState extends ConsumerState<SelectSoundData> {
  SoundCollection? _collection;

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final collection = _collection;
    if (collection == null) {
      final value = ref.watch(soundCollectionsProvider(widget.database));
      return Cancel(
        child: SimpleScaffold(
          title: widget.selectSoundCollectionTitle,
          body: AsyncValueBuilder(
            value: value,
            builder: (collections) {
              if (collections.isEmpty) {
                return const AlertText(text: 'There are no sound collections.');
              }
              return ListView.builder(
                itemBuilder: (context, index) {
                  final collection = collections[index];
                  return ListTile(
                    autofocus: index == 0,
                    title: Text(collection.name),
                    onTap: () => setState(() => _collection = collection),
                  );
                },
                itemCount: collections.length,
                shrinkWrap: true,
              );
            },
          ),
        ),
      );
    }
    final value = ref.watch(
      soundsProvider((database: widget.database, soundCollection: collection)),
    );
    return CallbackShortcuts(
      bindings: {
        recordShortcut: _pushRecordingScreen,
        const SingleActivator(LogicalKeyboardKey.escape): context.pop,
      },
      child: SimpleScaffold(
        actions: [
          IconButton(
            onPressed: _pushRecordingScreen,
            icon: const Icon(Icons.mic),
            tooltip: 'Record from microphone',
          ),
        ],
        title: widget.selectSoundTitle,
        body: AsyncValueBuilder(
          value: value,
          builder: (sounds) {
            if (sounds.isEmpty) {
              return AlertText(
                text:
                    // ignore: lines_longer_than_80_chars
                    'There are no sounds in the ${collection.name} collection.',
              );
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final sound = sounds[index];
                return PlaySoundSemantics(
                  sound: SoundFromDatabase(
                    database: widget.database,
                    id: sound.id,
                    destroy: false,
                    looping: widget.looping,
                    volume: defaultSoundVolume,
                  ),
                  child: ListTile(
                    autofocus: index == 0,
                    title: Text(sound.name),
                    subtitle: Text(filesize(sound.data.length)),
                    onTap: () {
                      context.pop();
                      widget.onChanged(sound);
                    },
                  ),
                );
              },
              itemCount: sounds.length,
              shrinkWrap: true,
            );
          },
        ),
      ),
    );
  }

  /// Push the recorder screen.
  Future<void> _pushRecordingScreen() async {
    final collection = _collection!;
    await context.pushWidgetBuilder(
      (_) => RecordScreen(
        database: widget.database,
        createSoundData: CreateSoundData(
          soundCollection: collection,
          name: widget.newRecordingName,
          onCreate: (soundData) {
            context.pop();
            widget.onChanged(soundData);
          },
        ),
      ),
    );
  }
}
