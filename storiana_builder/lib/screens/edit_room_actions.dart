import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart' hide Table;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/enums.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/screens/select_room.dart';
import 'package:storiana_builder/screens/select_room_action_button.dart';
import 'package:storiana_builder/shortcuts.dart';
import 'package:storiana_builder/widgets/edit_text_button.dart';
import 'package:storiana_builder/widgets/performable_actions_button.dart';
import 'package:storiana_builder/widgets/room_action_conditions_button.dart';
import 'package:storiana_builder/widgets/room_action_effects_button.dart';
import 'package:storiana_builder/widgets/room_button.dart';
import 'package:storiana_builder/widgets/sound_reference_button.dart';

/// The screen for editing the given [room]'s actions.
class EditRoomActions extends ConsumerWidget {
  /// Create an instance.
  const EditRoomActions({
    required this.database,
    required this.room,
    super.key,
  });

  /// The database to work with.
  final GameDatabase database;

  /// The room to edit.
  final Room room;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = roomActionsProvider((database: database, room: room));
    final value = ref.watch(provider);
    return CommonShortcuts(
      cancelCallback: context.pop,
      newCallback: () => _newRoomAction(ref),
      child: SimpleScaffold(
        title: 'Actions',
        body: AsyncValueBuilder.withDefaultValue(
          value: value,
          builder: (roomActions) {
            if (roomActions.isEmpty) {
              return AlertText(text: '${room.name} has no actions.');
            }
            final queries = roomActions
                .map(
                  (action) => database.managers.roomActions.filter(
                    (f) => f.id.equals(action.id),
                  ),
                )
                .toList();
            final actions = roomActions.map((action) {
              final query = database.managers.roomActions.filter(
                (f) => f.id.equals(action.id),
              );
              return PerformableActionsContext.fromActions([
                PerformableAction(
                  name: 'Move Action',
                  activator: moveShortcut,
                  invoke: () => context.pushWidgetBuilder(
                    (_) => SelectRoom(
                      database: database,
                      onDone: (room) async {
                        await query.update((o) => o(roomId: Value(room.id)));
                        ref.invalidate(provider);
                      },
                      currentRoom: room,
                    ),
                  ),
                ),
                DeleteAction(() async {
                  await query.delete();
                  ref.invalidate(provider);
                }),
              ]);
            }).toList();
            return TableBuilder(
              columns: [
                TableBuilderColumn(
                  header: 'Priority',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: EditTextButton(
                        focusNode: focusNode,
                        onDone: (value) async {
                          await queries[rowIndex].update(
                            (o) => o(priority: Value(int.parse(value))),
                          );
                          ref.invalidate(provider);
                        },
                        labelText: 'Priority',
                        text: '${roomActions[rowIndex].priority}',
                        title: 'Change Priority',
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                          FormBuilderValidators.integer(),
                        ]),
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'Name',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: EditTextButton(
                        focusNode: focusNode,
                        text: roomActions[rowIndex].name,
                        onDone: (value) async {
                          await queries[rowIndex].update(
                            (o) => o(name: Value(value)),
                          );
                          ref.invalidate(provider);
                        },
                        autofocus: rowIndex == 0,
                        labelText: 'Name',
                        title: 'Rename Action',
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'Button',
                  cellBuilder: (rowIndex, focusNode) {
                    final action = roomActions[rowIndex];
                    final query = queries[rowIndex];
                    return TableCell(
                      child: CallbackShortcuts(
                        bindings: actions[rowIndex].bindings,
                        child: PerformableActionsBuilder(
                          actions: [
                            for (final button in RoomActionButton.values)
                              PerformableAction(
                                name: button.name,
                                checked: action.button == button,
                                invoke: () async {
                                  await query.update(
                                    (o) => o(button: Value(button)),
                                  );
                                  ref.invalidate(provider);
                                },
                              ),
                          ],
                          builder: (builderContext, controller) => TextButton(
                            focusNode: focusNode,
                            onPressed: controller.toggle,
                            child: Text(action.button.name),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                TableBuilderColumn(
                  header: 'Sound',
                  cellBuilder: (rowIndex, focusNode) {
                    final action = roomActions[rowIndex];
                    return TableCell(
                      child: CallbackShortcuts(
                        bindings: actions[rowIndex].bindings,
                        child: SoundReferenceButton(
                          focusNode: focusNode,
                          database: database,
                          onChanged: (value) async {
                            await queries[rowIndex].update(
                              (o) => o(soundId: Value(value?.id)),
                            );
                            ref.invalidate(provider);
                          },
                          newRecordingName: '${room.name} ${action.name}',
                          soundReferenceId: action.soundId,
                        ),
                      ),
                    );
                  },
                ),
                TableBuilderColumn(
                  header: 'Destination',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: RoomButton(
                        focusNode: focusNode,
                        database: database,
                        onChanged: (value) async {
                          await queries[rowIndex].update(
                            (o) => o(destinationId: Value(value?.id)),
                          );
                          ref.invalidate(provider);
                        },
                        roomId: roomActions[rowIndex].destinationId,
                        noRoomTitle: 'Select Destination',
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'Conditions',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: RoomActionConditionsButton(
                        database: database,
                        roomAction: roomActions[rowIndex],
                        focusNode: focusNode,
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'Effects',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: RoomActionEffectsButton(
                        database: database,
                        roomAction: roomActions[rowIndex],
                        focusNode: focusNode,
                      ),
                    ),
                  ),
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
              rowCount: roomActions.length,
            );
          },
          defaultValue: <RoomAction>[],
        ),
        floatingActionButton: NewButton(
          onPressed: () => _newRoomAction(ref),
          tooltip: 'New room action',
        ),
      ),
    );
  }

  /// Create a new room action.
  Future<void> _newRoomAction(WidgetRef ref) => ref.context.pushWidgetBuilder(
    (_) => SelectRoomActionButton(
      onChanged: (button) async {
        await database.managers.roomActions.create(
          (o) => o(
            name: 'Untitled Action',
            button: RoomActionButton.a,
            roomId: room.id,
          ),
        );
        ref.invalidate(roomActionsProvider((database: database, room: room)));
      },
    ),
  );
}
