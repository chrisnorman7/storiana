import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/screens/select_room.dart';

/// A [ListTile] which allows selecting a new room.
class RoomListTile extends ConsumerWidget {
  /// Create an instance.
  const RoomListTile({
    required this.database,
    required this.roomId,
    required this.onChanged,
    this.title = 'Room',
    this.autofocus = false,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the room to use.
  final int roomId;

  /// The function to call when a new room is chosen.
  final ValueChanged<Room> onChanged;

  /// The title of the [ListTile].
  final String title;

  /// Whether the [ListTile] should be autofocused.
  final bool autofocus;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(roomProvider((database: database, id: roomId)));
    return AsyncValueBuilder(
      value: value,
      builder: (data) {
        final room = data.room;
        final zone = data.zone;
        return ListTile(
          autofocus: autofocus,
          title: Text(title),
          subtitle: Text('${zone.name} : ${room.name}'),
          onTap: () => context.pushWidgetBuilder(
            (_) => SelectRoom(
              database: database,
              onDone: onChanged,
              currentRoom: room,
            ),
          ),
        );
      },
      error: ErrorListTile.withPositional,
      loading: () => ListTile(
        autofocus: autofocus,
        title: Text(title),
        subtitle: const LoadingWidget(),
        onTap: () => context.pushWidgetBuilder(
          (_) => SelectRoom(database: database, onDone: onChanged),
        ),
      ),
    );
  }
}
