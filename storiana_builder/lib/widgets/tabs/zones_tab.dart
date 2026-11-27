import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/widgets/edit_text_button.dart';
import 'package:storiana_builder/widgets/performable_actions_button.dart';
import 'package:storiana_builder/widgets/rooms_button.dart';
import 'package:storiana_builder/widgets/sound_reference_button.dart';

/// The zones tab.
class ZonesTab extends ConsumerWidget {
  /// Create an instance.
  const ZonesTab({required this.database, super.key});

  /// The database to use.
  final GameDatabase database;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = zonesProvider(database);
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (zones) {
        if (zones.isEmpty) {
          return const AlertText(text: 'No zones have been created yet.');
        }
        final queries = zones
            .map(
              (zone) =>
                  database.managers.zones.filter((f) => f.id.equals(zone.id)),
            )
            .toList();
        final actions = zones.map((zone) {
          final query = database.managers.zones.filter(
            (f) => f.id.equals(zone.id),
          );
          return PerformableActionsContext.fromActions([
            DeleteAction(() async {
              final rooms = await ref.read(
                roomsProvider((database: database, zone: zone)).future,
              );
              if (rooms.isEmpty) {
                await query.delete();
                ref.invalidate(provider);
              } else if (context.mounted) {
                await context.showMessage(
                  // ignore: lines_longer_than_80_chars
                  message: 'You can only delete zones which have no rooms.',
                );
              }
            }),
          ]);
        }).toList();
        return TableBuilder(
          columns: [
            TableBuilderColumn(
              header: 'Rooms',
              cellBuilder: (rowIndex, focusNode) => TableCell(
                child: CallbackShortcuts(
                  bindings: actions[rowIndex].bindings,
                  child: RoomsButton(
                    database: database,
                    zone: zones[rowIndex],
                    autofocus: rowIndex == 0,
                    focusNode: focusNode,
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
                    text: zones[rowIndex].name,
                    onDone: (value) async {
                      await queries[rowIndex].update(
                        (o) => o(name: Value(value)),
                      );
                      ref.invalidate(provider);
                    },
                    autofocus: rowIndex == 0,
                    labelText: 'Name',
                    title: 'Rename Zone',
                  ),
                ),
              ),
            ),
            TableBuilderColumn(
              header: 'Music',
              cellBuilder: (rowIndex, focusNode) {
                final zone = zones[rowIndex];
                return TableCell(
                  child: CallbackShortcuts(
                    bindings: actions[rowIndex].bindings,
                    child: SoundReferenceButton(
                      focusNode: focusNode,
                      database: database,
                      onChanged: (value) async {
                        await queries[rowIndex].update(
                          (o) => o(musicId: Value(value?.id)),
                        );
                        ref.invalidate(provider);
                      },
                      newRecordingName: '${zone.name} music',
                      soundReferenceId: zone.musicId,
                      looping: true,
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
          rowCount: zones.length,
        );
      },
    );
  }
}
