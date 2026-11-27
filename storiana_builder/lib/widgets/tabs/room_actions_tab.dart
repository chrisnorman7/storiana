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
import 'package:storiana_builder/shortcuts.dart';
import 'package:storiana_builder/widgets/room_button.dart';
import 'package:storiana_builder/widgets/sound_reference_button.dart';

/// The tab for viewing room actions.
class RoomActionsTab extends ConsumerWidget {
  /// Create an instance.
  const RoomActionsTab({required this.database, required this.room, super.key});

  /// The database to use.
  final GameDatabase database;

  /// The room to view actions for.
  final Room room;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = roomActionsProvider((database: database, room: room));
    final value = ref.watch(provider);
    return AsyncValueBuilder.withDefaultValue(
      value: value,
      builder: (actions) {
        if (actions.isEmpty) {
          return AlertText(text: '${room.name} has no actions.');
        }
        return Table(
          children: [
            for (var i = 0; i <= actions.length; i++)
              () {
                if (i == 0) {
                  return TableRow(
                    children: [
                      'Priority',
                      'Name',
                      'Button',
                      'Sound',
                      'Destination',
                      'More Actions',
                    ].map(Text.new).toList(),
                  );
                }
                final action = actions[i - 1];
                final query = database.managers.roomActions.filter(
                  (f) => f.id.equals(action.id),
                );
                return TableRow(
                  children: [
                    TextButton(
                      onPressed: () => context.pushWidgetBuilder(
                        (innerContext) => GetText(
                          onDone: (value) async {
                            context.pop();
                            await query.update(
                              (o) => o(priority: Value(int.parse(value))),
                            );
                            ref.invalidate(provider);
                          },
                          labelText: 'Priority',
                          text: '${action.priority}',
                          title: 'Change Priority',
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(),
                            FormBuilderValidators.integer(),
                          ]),
                        ),
                      ),
                      child: Text('${action.priority}'),
                    ),
                    TextButton(
                      onPressed: () => context.pushWidgetBuilder(
                        (innerContext) => GetText(
                          onDone: (value) async {
                            innerContext.pop();
                            await query.update((o) => o(name: Value(value)));
                            ref.invalidate(provider);
                          },
                          labelText: 'Name',
                          text: action.name,
                          title: 'Rename Action',
                          validator: FormBuilderValidators.required(),
                        ),
                      ),
                      autofocus: i == 1,
                      child: Text(action.name),
                    ),
                    PerformableActionsBuilder(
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
                        onPressed: controller.toggle,
                        child: Text(action.button.name),
                      ),
                    ),
                    SoundReferenceButton(
                      database: database,
                      onChanged: (value) async {
                        await query.update((o) => o(soundId: Value(value?.id)));
                        ref.invalidate(provider);
                      },
                      newRecordingName: '${room.name} ${action.name}',
                      soundReferenceId: action.soundId,
                    ),
                    RoomButton(
                      database: database,
                      onChanged: (value) async {
                        await query.update(
                          (o) => o(destinationId: Value(value?.id)),
                        );
                        ref.invalidate(provider);
                      },
                      roomId: action.destinationId,
                      noRoomTitle: 'Select Destination',
                    ),
                    PerformableActionsBuilder(
                      actions: [
                        PerformableAction(
                          name: 'Move Action',
                          activator: moveShortcut,
                          invoke: () => context.pushWidgetBuilder(
                            (_) => SelectRoom(
                              database: database,
                              onDone: (room) async {
                                await query.update(
                                  (o) => o(roomId: Value(room.id)),
                                );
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
                      ],
                      builder: (builderContext, controller) => IconButton(
                        onPressed: controller.toggle,
                        icon: const Icon(Icons.more_vert),
                        tooltip: '${action.name} more actions',
                      ),
                    ),
                  ],
                );
              }(),
          ],
        );
      },
      defaultValue: <RoomAction>[],
    );
  }
}
