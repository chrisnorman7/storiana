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
import 'package:storiana_builder/screens/record_screen.dart';
import 'package:storiana_builder/shortcuts.dart';

/// A screen for selecting a new sound data.
class SelectSoundData extends ConsumerStatefulWidget {
  /// Create an instance.
  const SelectSoundData({
    required this.database,
    required this.onChanged,
    required this.newRecordingName,
    required this.soundDataId,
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
    final id = widget.soundDataId;
    if (id == null) {
      return _getWidget(null);
    }
    final value = ref.watch(soundProvider((database: widget.database, id: id)));
    return AsyncValueBuilder(
      value: value,
      builder: _getWidget,
      error: ErrorScreen.withPositional,
      loading: () => _getWidget(null),
    );
  }

  /// Get the widget.
  Widget _getWidget(SoundData? soundData) {
    final collection = _collection;
    if (collection == null) {
      final value = ref.watch(soundCollectionsProvider(widget.database));
      return CommonShortcuts(
        cancelCallback: context.pop,
        newCallback: _newCollection,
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
                    selected: collection.id == soundData?.collectionId,
                    title: Text(collection.name),
                    onTap: () => setState(() => _collection = collection),
                  );
                },
                itemCount: collections.length,
                shrinkWrap: true,
              );
            },
          ),
          floatingActionButton: NewButton(
            onPressed: _newCollection,
            tooltip: 'New sound collection',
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
        newShortcut: () => _newSoundFile(collection),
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
                  sound: SoundFromDatabase.fromSoundData(
                    database: widget.database,
                    soundData: sound,
                    destroy: false,
                    looping: widget.looping,
                    volume: defaultSoundVolume,
                  ),
                  child: ListTile(
                    autofocus: index == 0,
                    selected: sound.id == soundData?.id,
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
        floatingActionButton: NewButton(
          onPressed: () => _newSoundFile(collection),
          tooltip: 'New sound file',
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

  /// Create a new sound category.
  Future<void> _newCollection() => context.pushWidgetBuilder(
    (_) => GetText(
      onDone: (value) async {
        context.pop();
        final collection = await widget.database.managers.soundCollections
            .createReturning((o) => o(name: value));
        ref.invalidate(soundCollectionsProvider(widget.database));
        if (mounted) {
          setState(() {
            _collection = collection;
          });
        }
      },
      labelText: 'Collection name',
      title: 'New Collection',
    ),
  );

  /// Add a new sound to [collection].
  Future<void> _newSoundFile(SoundCollection collection) async {
    final soundFile = await openFile(
      acceptedTypeGroups: [audioFileExtensionsGroup],
      confirmButtonText: 'Import',
    );
    if (soundFile == null) {
      return;
    }
    if (!SoLoud.instance.isInitialized) {
      await SoLoud.instance.init();
    }
    final filePath = soundFile.path;
    final bytes = await soundFile.readAsBytes();
    final soundName = path.basename(filePath);
    try {
      final source = await SoLoud.instance.loadMem(filePath, bytes);
      await SoLoud.instance.disposeSource(source);
      // ignore: avoid_catches_without_on_clauses
    } catch (e) {
      if (mounted) {
        await context.showMessage(
          message: 'Error loading file ${soundFile.path}: $e',
        );
      }
      return;
    }
    final soundData = await widget.database.transaction(() async {
      final buffer = Uint8List.fromList(bytes);
      final query = widget.database.managers.soundDatas.filter(
        (f) => f.data.equals(buffer) & f.collectionId.id.equals(collection.id),
      );
      final maybe = await query.getSingleOrNull();
      if (maybe == null) {
        return await widget.database.managers.soundDatas.createReturning(
          (o) => o(collectionId: collection.id, name: soundName, data: buffer),
        );
      } else {
        await query.update((o) => o(name: Value(soundName)));
        return query.getSingle();
      }
    });
    ref.invalidate(
      soundsProvider((database: widget.database, soundCollection: collection)),
    );
    if (mounted) {
      context.pop();
      widget.onChanged(soundData);
    }
  }
}
