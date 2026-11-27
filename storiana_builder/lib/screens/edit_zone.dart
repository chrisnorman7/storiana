import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/widgets/tabs/rooms_tab.dart';
import 'package:storiana_builder/widgets/tabs/world_flags_tab.dart';

/// A screen for editing a [zone].
class EditZone extends ConsumerWidget {
  /// Create an instance.
  const EditZone({required this.database, required this.zone, super.key});

  /// The database to be used.
  final GameDatabase database;

  /// The zone to edit.
  final Zone zone;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = zoneProvider((database: database, id: zone.id));
    final value = ref.watch(provider);
    return Cancel(
      child: AsyncValueBuilder.withDefaultValue(
        value: value,
        builder: (data) => TabbedScaffold(
          tabs: [
            TabbedScaffoldTab(
              title: 'Rooms',
              icon: const Text('The rooms in the zone'),
              child: CommonShortcuts(
                child: RoomsTab(database: database, zone: zone),
                newCallback: () => _newRoom(ref),
              ),
              floatingActionButton: NewButton(
                onPressed: () => _newRoom(ref),
                tooltip: 'New room',
              ),
            ),
            TabbedScaffoldTab(
              title: 'Flags',
              icon: const Text(
                'The flags which have been assigned to this zone',
              ),
              child: CommonShortcuts(
                newCallback: () => _newWorldFlag(ref),
                child: WorldFlagsTab(database: database, zone: zone),
              ),
              floatingActionButton: NewButton(
                onPressed: () => _newWorldFlag(ref),
                tooltip: 'New world flag',
              ),
            ),
          ],
          key: ValueKey('edit-zone-${data.id}'),
        ),
        defaultValue: zone,
        error: ErrorScreen.withPositional,
      ),
    );
  }

  /// Create a new room.
  Future<void> _newRoom(WidgetRef ref) async {
    await database.managers.rooms.create(
      (o) => o(name: 'Untitled Room', zoneId: zone.id),
    );
    ref.invalidate(roomsProvider((database: database, zone: zone)));
  }

  /// Add a new world flag to this zone.
  Future<void> _newWorldFlag(WidgetRef ref) async {
    await database.managers.worldFlags.create(
      (o) => o(name: 'Untitled Flag', zoneId: Value(zone.id)),
    );
    ref.invalidate(worldFlagsProvider(database));
  }
}
