import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/screens/edit_room_actions.dart';
import 'package:storiana_builder/shortcuts.dart';
import 'package:storiana_builder/widgets/edit_text_button.dart';
import 'package:storiana_builder/widgets/performable_actions_button.dart';
import 'package:storiana_builder/widgets/sound_reference_button.dart';

/// Show all rooms in [zone].
class RoomsTab extends ConsumerWidget {
  /// Create an instance.
  const RoomsTab({required this.database, required this.zone, super.key});

  /// The database to use.
  final GameDatabase database;

  /// The zone to show rooms for.
  final Zone zone;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = roomsProvider((database: database, zone: zone));
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (rooms) {
        if (rooms.isEmpty) {
          return const AlertText(text: 'This zone has no rooms.');
        }
        final queries = rooms
            .map(
              (room) =>
                  database.managers.rooms.filter((f) => f.id.equals(room.id)),
            )
            .toList();
        final actions = rooms.map((room) {
          final query = database.managers.rooms.filter(
            (f) => f.id.equals(room.id),
          );
          return PerformableActionsContext.fromActions([
            PerformableAction(
              name: 'Edit Actions',
              activator: editActionsShortcut,
              invoke: () => context.pushWidgetBuilder(
                (_) => EditRoomActions(database: database, room: room),
              ),
            ),
            DeleteAction(() async {
              final String error;
              final actions = await database.managers.roomActions
                  .filter((f) => f.destinationId.id.equals(room.id))
                  .get();
              final startingPoints = await database.managers.startingPoints
                  .filter((f) => f.roomId.id.equals(room.id))
                  .get();
              if (actions.isNotEmpty) {
                final destinationNames = actions.map((action) => action.name);
                error =
                    // ignore: lines_longer_than_80_chars
                    '${room.name} is the destination for: ${destinationNames.join(", ")}.';
              } else if (startingPoints.isNotEmpty) {
                final startingPointNames = startingPoints.map(
                  (startingPoint) => startingPoint.name,
                );
                error =
                    // ignore: lines_longer_than_80_chars
                    '${room.name} is the starting room for: ${startingPointNames.join(", ")}.';
              } else {
                await query.delete();
                ref.invalidate(provider);
                return;
              }
              if (context.mounted) {
                await context.showMessage(message: error);
              }
            }),
          ]);
        }).toList();
        return TableBuilder(
          columns: [
            TableBuilderColumn(
              header: 'Name',
              cellBuilder: (rowIndex, focusNode) => TableCell(
                child: CallbackShortcuts(
                  bindings: actions[rowIndex].bindings,
                  child: EditTextButton(
                    focusNode: focusNode,
                    text: rooms[rowIndex].name,
                    onDone: (value) async {
                      await queries[rowIndex].update(
                        (o) => o(name: Value(value)),
                      );
                      ref.invalidate(provider);
                    },
                    autofocus: rowIndex == 0,
                  ),
                ),
              ),
            ),
            TableBuilderColumn(
              header: 'Ambiance',
              cellBuilder: (rowIndex, focusNode) {
                final room = rooms[rowIndex];
                return TableCell(
                  child: CallbackShortcuts(
                    bindings: actions[rowIndex].bindings,
                    child: SoundReferenceButton(
                      database: database,
                      onChanged: (value) async {
                        await queries[rowIndex].update(
                          (o) => o(ambianceSoundId: Value(value?.id)),
                        );
                        ref.invalidate(provider);
                      },
                      newRecordingName: '${zone.name} ${room.name} ambiance',
                      focusNode: focusNode,
                      looping: true,
                      soundReferenceId: room.ambianceSoundId,
                    ),
                  ),
                );
              },
            ),
            TableBuilderColumn(
              header: 'Description Sound',
              cellBuilder: (rowIndex, focusNode) => TableCell(
                child: CallbackShortcuts(
                  bindings: actions[rowIndex].bindings,
                  child: SoundReferenceButton(
                    focusNode: focusNode,
                    database: database,
                    onChanged: (value) async {
                      await queries[rowIndex].update(
                        (o) => o(descriptionSoundId: Value(value?.id)),
                      );
                      ref.invalidate(provider);
                    },
                    newRecordingName:
                        '${zone.name} ${rooms[rowIndex].name} description',
                    soundReferenceId: rooms[rowIndex].descriptionSoundId,
                  ),
                ),
              ),
            ),
            TableBuilderColumn(
              header: 'Test',
              cellBuilder: (rowIndex, focusNode) {
                final room = rooms[rowIndex];
                return TableCell(
                  child: CallbackShortcuts(
                    bindings: actions[rowIndex].bindings,
                    child: TextButton(
                      onPressed: () async {
                        final player = GamePlayer(
                          id: newId(),
                          startingPointId: -1,
                          roomId: room.id,
                          worldFlagValues: {},
                        );
                        final config = await ref.read(
                          gameConfigurationProvider(database).future,
                        );
                        if (context.mounted) {
                          await context.pushWidgetBuilder(
                            (_) => Cancel(
                              child: PlayGame(
                                database: database,
                                playerOptions: PlayerOptions(
                                  players: {
                                    config.uuid: [player],
                                  },
                                ),
                                gamePlayer: player,
                              ),
                            ),
                          );
                        }
                      },
                      child: Text('Test ${room.name}'),
                    ),
                  ),
                );
              },
            ),
            TableBuilderColumn(
              header: 'More Actions',
              cellBuilder: (rowIndex, focusNode) => TableCell(
                child: PerformableActionsButton(
                  focusNode: focusNode,
                  actions: actions[rowIndex].actions,
                ),
              ),
            ),
          ],
          rowCount: rooms.length,
        );
      },
    );
  }
}
