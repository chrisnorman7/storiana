import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/screens/select_room.dart';
import 'package:storiana_builder/widgets/sound_reference_list_tile.dart';
import 'package:storiana_builder/widgets/tabs/sounds_tab.dart';
import 'package:storiana_builder/widgets/tabs/starting_points_tab.dart';
import 'package:storiana_builder/widgets/tabs/world_flags_tab.dart';
import 'package:storiana_builder/widgets/tabs/zones_tab.dart';

/// The game editor screen.
class EditGame extends ConsumerStatefulWidget {
  /// Create an instance.
  const EditGame({required this.database, super.key});

  /// The database to use.
  final GameDatabase database;

  /// Create state for this widget.
  @override
  EditGameState createState() => EditGameState();
}

/// State for [EditGame].
class EditGameState extends ConsumerState<EditGame> {
  /// The form key to use.
  late final GlobalKey<FormState> _formKey;

  /// The database to use.
  late final GameDatabase db;

  /// The controller for editing the game name.
  late final TextEditingController _nameController;

  /// Initialise state.
  @override
  void initState() {
    super.initState();
    db = widget.database;
    _formKey = GlobalKey();
    _nameController = TextEditingController();
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    super.dispose();
    db.close();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final provider = gameConfigurationProvider(db);
    final actions = <Widget>[
      IconButton(
        onPressed: () async {
          final playerOptions = await ref.read(playerOptionsProvider.future);
          if (context.mounted) {
            await context.pushWidgetBuilder(
              (_) => PlayGame(database: db, playerOptions: playerOptions),
            );
          }
        },
        icon: const Icon(Icons.play_arrow),
        tooltip: 'Play game',
      ),
    ];
    final value = ref.watch(provider);
    return Cancel(
      child: TabbedScaffold(
        tabs: [
          TabbedScaffoldTab(
            actions: actions,
            title: 'Zones',
            icon: const Text('The zones in the game'),
            child: CommonShortcuts(
              newCallback: _newZone,
              child: ZonesTab(database: db),
            ),
            floatingActionButton: NewButton(
              onPressed: _newZone,
              tooltip: 'New zone',
            ),
          ),
          TabbedScaffoldTab(
            actions: actions,
            title: 'Sounds',
            icon: const Text('The sounds in the game'),
            child: CommonShortcuts(
              newCallback: _newSoundCollection,
              child: SoundsTab(database: db),
            ),
            floatingActionButton: NewButton(
              onPressed: _newSoundCollection,
              tooltip: 'New sound collection',
            ),
          ),
          TabbedScaffoldTab(
            actions: actions,
            title: 'Starting Points',
            icon: const Text('Where players can start the game'),
            child: CommonShortcuts(
              newCallback: _newStartingPoint,
              child: StartingPointsTab(database: db),
            ),
            floatingActionButton: NewButton(
              onPressed: _newStartingPoint,
              tooltip: 'New starting point',
            ),
          ),
          TabbedScaffoldTab(
            actions: actions,
            title: 'World Flags',
            icon: const Text('The flags which can be used by room actions'),
            child: CommonShortcuts(
              newCallback: _newWorldFlag,
              child: WorldFlagsTab(database: db),
            ),
            floatingActionButton: NewButton(
              onPressed: _newWorldFlag,
              tooltip: 'New world flag',
            ),
          ),
          TabbedScaffoldTab(
            actions: actions,
            title: 'Configuration',
            icon: const Text('Global settings for the game'),
            child: AsyncValueBuilder(
              value: value,
              builder: (configuration) {
                _nameController.text = configuration.name;
                final query = db.managers.gameConfigurations.filter(
                  (f) => f.id.equals(configuration.id),
                );
                return SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          autofocus: true,
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Game name',
                          ),
                          selectAllOnFocus: true,
                          onEditingComplete: _saveConfiguration,
                        ),
                        SoundReferenceListTile(
                          database: db,
                          onChanged: (value) async {
                            await query.update(
                              (o) => o(musicId: Value(value?.id)),
                            );
                            ref.invalidate(provider);
                          },
                          newRecordingName: '${configuration.name} Main Theme',
                          looping: true,
                          soundReferenceId: configuration.musicId,
                          title: 'Music',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Save the game configuration.
  Future<void> _saveConfiguration() async {
    if (_formKey.currentState?.validate() ?? false) {
      final provider = gameConfigurationProvider(db);
      final configuration = await ref.read(provider.future);
      final query = db.managers.gameConfigurations.filter(
        (f) => f.id.equals(configuration.id),
      );
      await query.update((o) => o(name: Value(_nameController.text)));
      ref.invalidate(provider);
    }
  }

  /// Create a new zone.
  Future<void> _newZone() async {
    await db.managers.zones.create((o) => o(name: 'Untitled Zone'));
    ref.invalidate(zonesProvider(db));
  }

  /// Create a new sound collection.
  Future<void> _newSoundCollection() async {
    await db.managers.soundCollections.create(
      (o) => o(name: 'Untitled Collection'),
    );
    ref.invalidate(soundCollectionsProvider(db));
  }

  /// Create a new starting point.
  Future<void> _newStartingPoint() async => context.pushWidgetBuilder(
    (_) => SelectRoom(
      database: db,
      onDone: (room) async {
        await db.managers.startingPoints.create(
          (o) => o(name: 'Untitled Starting Point', roomId: room.id),
        );
        ref.invalidate(startingPointsProvider(db));
      },
    ),
  );

  /// Create a new world flag.
  Future<void> _newWorldFlag() async {
    await db.managers.worldFlags.create((o) => o(name: 'Untitled Flag'));
    ref.invalidate(worldFlagsProvider(db));
  }
}
