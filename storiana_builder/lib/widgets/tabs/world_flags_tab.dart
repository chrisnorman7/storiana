import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/screens/edit_state_names.dart';
import 'package:storiana_builder/screens/select_zone.dart';
import 'package:storiana_builder/shortcuts.dart';
import 'package:storiana_builder/widgets/edit_text_button.dart';
import 'package:storiana_builder/widgets/performable_actions_button.dart';
import 'package:storiana_builder/widgets/world_flag_value_button.dart';

/// The world flags tab.
class WorldFlagsTab extends ConsumerWidget {
  /// Create an instance.
  const WorldFlagsTab({required this.database, this.zone, super.key});

  /// The database to use.
  final GameDatabase database;

  /// An optional zone to filter flags by.
  final Zone? zone;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = worldFlagsProvider(database);
    final value = ref.watch(provider);
    return AsyncValueBuilder.withDefaultValue(
      value: value,
      builder: (flags) {
        final z = zone;
        if (z != null) {
          flags.removeWhere((flag) => flag.zoneId != z.id);
        }
        if (flags.isEmpty) {
          return const AlertText(text: 'No world flags have been created yet.');
        }
        final queries = flags
            .map(
              (flag) => database.managers.worldFlags.filter(
                (f) => f.id.equals(flag.id),
              ),
            )
            .toList();
        final actions = flags.map((flag) {
          final query = database.managers.worldFlags.filter(
            (f) => f.id.equals(flag.id),
          );
          return PerformableActionsContext.fromActions([
            PerformableAction(
              name: 'Move',
              activator: moveShortcut,
              invoke: () => context.pushWidgetBuilder(
                (_) => SelectZone(
                  database: database,
                  onChanged: (value) async {
                    await query.update((o) => o(zoneId: Value(value.id)));
                    ref.invalidate(provider);
                  },
                  zoneId: flag.zoneId,
                ),
              ),
            ),
            DeleteAction(() async {
              final String? error;
              final effects = await database.managers.roomActionEffects
                  .filter((f) => f.worldFlagId.id.equals(flag.id))
                  .get();
              final startingPointWorldFlagValues = await database
                  .managers
                  .startingPointWorldFlagValues
                  .filter((f) => f.worldFlagId.id.equals(flag.id))
                  .get();
              final conditions = await database.managers.roomActionConditions
                  .filter((f) => f.worldFlagId.id.equals(flag.id))
                  .get();
              if (effects.isNotEmpty) {
                error =
                    // ignore: lines_longer_than_80_chars
                    '${flag.name} is used as an effect by ${effects.length} actions.';
              } else if (startingPointWorldFlagValues.isNotEmpty) {
                error =
                    // ignore: lines_longer_than_80_chars
                    '${flag.name} is affected by ${startingPointWorldFlagValues.length} starting points.';
              } else if (conditions.isNotEmpty) {
                error =
                    // ignore: lines_longer_than_80_chars
                    '${flag.name} is referenced by ${conditions.length} conditions.';
              } else {
                error = null;
              }
              if (error == null) {
                await query.delete();
                ref.invalidate(provider);
              } else if (context.mounted) {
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
                    text: flags[rowIndex].name,
                    onDone: (value) async {
                      await queries[rowIndex].update(
                        (o) => o(name: Value(value)),
                      );
                      ref.invalidate(provider);
                    },
                    autofocus: rowIndex == 0,
                    labelText: 'Name',
                    title: 'Rename Flag',
                  ),
                ),
              ),
            ),
            TableBuilderColumn(
              header: 'Default Value',
              cellBuilder: (rowIndex, focusNode) {
                final flag = flags[rowIndex];
                return TableCell(
                  child: CallbackShortcuts(
                    bindings: actions[rowIndex].bindings,
                    child: WorldFlagValueButton(
                      worldFlag: flag,
                      value: flag.defaultValue,
                      onChanged: (value) async {
                        await queries[rowIndex].update(
                          (o) => o(defaultValue: Value(value)),
                        );
                        ref.invalidate(provider);
                      },
                      focusNode: focusNode,
                    ),
                  ),
                );
              },
            ),
            TableBuilderColumn(
              header: 'State Names',
              cellBuilder: (rowIndex, focusNode) {
                final flag = flags[rowIndex];
                if (flag.stateNames.isNotEmpty || flag.defaultValue == 0) {
                  return TableCell(
                    child: TextButton(
                      focusNode: focusNode,
                      onPressed: () => context.pushWidgetBuilder(
                        (_) =>
                            EditStateNames(database: database, worldFlag: flag),
                      ),
                      child: Text(
                        flag.stateNames.isEmpty
                            ? 'Create State Names'
                            : flag.stateNames.join(' | '),
                      ),
                    ),
                  );
                }
                return TableCell(
                  child: TextButton(
                    focusNode: focusNode,
                    onPressed: () {},
                    child: const Text('Default value must be 0'),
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
          rowCount: flags.length,
        );
      },
      defaultValue: <WorldFlag>[],
    );
  }
}
