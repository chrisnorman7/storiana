import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';

/// A screen for selecting a room.
class SelectRoom extends ConsumerStatefulWidget {
  /// Create an instance.
  const SelectRoom({
    required this.database,
    required this.onDone,
    this.currentRoom,
    this.selectZoneTitle = 'Select Zone',
    this.selectRoomTitle = 'Select Room',
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when a new room is selected.
  final ValueChanged<Room> onDone;

  /// The current room.
  final Room? currentRoom;

  /// The title of the screen for selecting a zone.
  final String selectZoneTitle;

  /// The title of the select room screen.
  final String selectRoomTitle;

  /// Create state for this widget.
  @override
  SelectRoomState createState() => SelectRoomState();
}

/// State for [SelectRoom].
class SelectRoomState extends ConsumerState<SelectRoom> {
  Zone? _zone;

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final currentRoom = widget.currentRoom;
    final zone = _zone;
    if (zone == null) {
      final value = ref.watch(zonesProvider(widget.database));
      return Cancel(
        child: SimpleScaffold(
          title: widget.selectZoneTitle,
          body: AsyncValueBuilder(
            value: value,
            builder: (zones) {
              if (zones.isEmpty) {
                return const AlertText(text: 'This game has no zones.');
              }
              return ListView.builder(
                itemBuilder: (context, index) {
                  final zone = zones[index];
                  return PlaySoundReferenceSemantics(
                    database: widget.database,
                    looping: true,
                    soundId: zone.musicId,
                    child: ListTile(
                      autofocus: index == 0,
                      selected: currentRoom?.zoneId == zone.id,
                      title: Text(zone.name),
                      onTap: () => setState(() => _zone = zone),
                    ),
                  );
                },
                itemCount: zones.length,
                shrinkWrap: true,
              );
            },
          ),
        ),
      );
    }
    final value = ref.watch(
      roomsProvider((database: widget.database, zone: zone)),
    );
    return Cancel(
      child: SimpleScaffold(
        title: widget.selectRoomTitle,
        body: AsyncValueBuilder(
          value: value,
          builder: (rooms) {
            if (rooms.isEmpty) {
              return AlertText(text: 'There are no rooms in ${zone.name}.');
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final room = rooms[index];
                return PlaySoundReferenceSemantics(
                  database: widget.database,
                  soundId: room.descriptionSoundId,
                  child: ListTile(
                    autofocus: index == 0,
                    selected: currentRoom?.id == room.id,
                    title: Text(room.name),
                    onTap: () {
                      context.pop();
                      widget.onDone(room);
                    },
                  ),
                );
              },
              itemCount: rooms.length,
              shrinkWrap: true,
            );
          },
        ),
      ),
      onCancel: () => setState(() => _zone = null),
    );
  }
}
