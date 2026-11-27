import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/widgets/room_list_tile.dart';
import 'package:storiana_builder/widgets/sound_reference_list_tile.dart';
import 'package:storiana_builder/widgets/tabs/starting_point_world_flag_values_tab.dart';

/// The screen for editing a starting point.
class EditStartingPoint extends ConsumerWidget {
  /// Create an instance.
  const EditStartingPoint({
    required this.database,
    required this.startingPointId,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the starting point to edit.
  final int startingPointId;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = startingPointProvider((
      database: database,
      id: startingPointId,
    ));
    final value = ref.watch(provider);
    final query = database.managers.startingPoints.filter(
      (f) => f.id.equals(startingPointId),
    );
    return Cancel(
      child: AsyncValueBuilder(
        value: value,
        builder: (startingPoint) => TabbedScaffold(
          tabs: [
            TabbedScaffoldTab(
              title: 'Settings',
              icon: const Text('The settings for the starting point'),
              child: ListView(
                shrinkWrap: true,
                children: [
                  TextListTile(
                    value: startingPoint.name,
                    onChanged: (name) async {
                      await query.update((o) => o(name: Value(name)));
                      ref.invalidate(startingPointsProvider(database));
                    },
                    header: 'Name',
                    autofocus: true,
                    labelText: 'Name',
                    title: 'Rename Starting Point',
                  ),
                  RoomListTile(
                    database: database,
                    roomId: startingPoint.roomId,
                    onChanged: (value) async {
                      await query.update((o) => o(roomId: Value(value.id)));
                      ref.invalidate(provider);
                    },
                    title: 'Starting Room',
                  ),
                  SoundReferenceListTile(
                    database: database,
                    onChanged: (value) async {
                      await query.update((o) => o(earconId: Value(value?.id)));
                      ref.invalidate(startingPointsProvider(database));
                    },
                    newRecordingName: '${startingPoint.name} Earcon',
                    soundReferenceId: startingPoint.earconId,
                    title: 'Earcon',
                  ),
                ],
              ),
            ),
            TabbedScaffoldTab(
              title: 'World Flags',
              icon: const Text(
                'The values which have been overridden by this starting point.',
              ),
              child: StartingPointWorldFlagValuesTab(
                database: database,
                startingPointId: startingPointId,
              ),
            ),
          ],
        ),
        error: ErrorScreen.withPositional,
        loading: LoadingScreen.new,
      ),
    );
  }
}
