import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ifb/database/database.dart';
import 'package:ifb/performable_actions/delete_action.dart';
import 'package:ifb/providers.dart';
import 'package:ifb/screens/select_room.dart';
import 'package:ifb/widgets/async_value_builder.dart';
import 'package:ifb/widgets/play_sound_reference_semantics.dart';
import 'package:material_ui/material_ui.dart';

/// A [TextButton] which allows selecting a new room.
class RoomButton extends ConsumerWidget {
  /// Create an instance.
  const RoomButton({
    required this.database,
    required this.onChanged,
    this.roomId,
    this.noRoomTitle = '<Select Room>',
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when a new room is selected.
  final ValueChanged<Room?> onChanged;

  /// The ID of the room to use.
  final int? roomId;

  /// The text to use when no room has been selected.
  final String noRoomTitle;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = roomId;
    if (id == null) {
      return TextButton(
        focusNode: focusNode,
        onPressed: () => context.pushWidgetBuilder(
          (_) => SelectRoom(database: database, onDone: onChanged),
        ),
        child: Text(noRoomTitle),
      );
    }
    final value = ref.watch(roomProvider((database: database, id: id)));
    return AsyncValueBuilder(
      value: value,
      builder: (data) {
        final room = data.room;
        final zone = data.zone;
        return PlaySoundReferenceSemantics(
          database: database,
          looping: true,
          soundId: zone.musicId,
          child: PlaySoundReferenceSemantics(
            database: database,
            soundId: room.descriptionSoundId,
            child: PerformableActionsBuilder(
              actions: [DeleteAction(() => onChanged(null))],
              builder: (builderContext, controller) => Column(
                children: [
                  TextButton(
                    focusNode: focusNode,
                    onPressed: () => context.pushWidgetBuilder(
                      (_) => SelectRoom(
                        database: database,
                        onDone: onChanged,
                        currentRoom: room,
                      ),
                    ),
                    child: Text('${zone.name} : ${room.name}'),
                  ),
                  IconButton(
                    onPressed: controller.toggle,
                    icon: const Icon(Icons.more_vert),
                    tooltip: 'More actions',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
